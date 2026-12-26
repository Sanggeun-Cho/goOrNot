#!/usr/bin/env bash
# 비밀값이 담기는 이름의 파일이 추적되고 있거나, 커밋된 설정에 실제 값이 있으면 실패한다.
set -euo pipefail

PATTERN='(^|/)(\.env(\..+)?|.+\.env|.+\.pem|.+\.key|.+\.p12|.+\.jks|API_key\.txt|accessKeys\.csv|service-account.*\.json|application(-.+)?\.(yml|yaml|properties))$'
# 가짜 값만 담은 파일과, 아래에서 내용을 따로 검사하는 파일
ALLOWED='^\.env\.example$|^src/test/resources/application-test\.yml$|^src/main/resources/application\.yml$'

found="$(git -c core.quotePath=false ls-files | grep -E "$PATTERN" | grep -vE "$ALLOWED" || true)"

if [ -n "$found" ]; then
  echo "::error::비밀값이 담기는 파일이 저장소에 있습니다. 이미 push 했다면 값을 교체하세요."
  echo "$found"
  exit 1
fi

# application.yml 의 비밀 키는 ${이름} 그대로여야 한다. 기본값(${이름:값})도 실제 값이 될 수 있어 막는다
leaked="$(grep -nE '^\s*(url|username|password|tokenSecretKey|service-key|rest-api-key)\s*:' src/main/resources/application.yml \
  | grep -vE ':\s*\$\{[A-Z_]+\}\s*$' | cut -d: -f1,2 || true)"
# .env.example 의 비밀 항목은 비어 있어야 한다
leaked+=$'\n'"$(grep -nE '^(DB_USERNAME|DB_PASSWORD|JWT_SECRET|TOURAPI_SERVICE_KEY|KAKAO_REST_API_KEY)=.*[^[:space:]]' .env.example \
  | sed -E 's/=.*//; s/^/ .env.example:/' || true)"

if [ -n "${leaked//[[:space:]]/}" ]; then
  echo "::error::커밋된 설정에 실제 값이 있습니다. 이미 push 했다면 값을 교체하세요. (줄:키)"
  echo "$leaked"
  exit 1
fi

echo "비밀 파일 없음"
