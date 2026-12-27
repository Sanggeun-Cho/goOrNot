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

# application.yml: 비밀값일 수 있는 이름이 든 줄은 주석까지 모두 보고, 값이 ${이름} 뿐인 줄과 공개해도 되는 줄만 통과시킨다.
# 기본값(${이름:값})도 실제 값이 될 수 있어 막는다
SENSITIVE='pass|secret|key|token|user|url|webhook|credential'
SAFE='^\s*[A-Za-z-]+:\s*\$\{[A-Z_]+\}\s*$|^\s*(tokenPrefix: Bearer|accessKey: Authorization|refreshKey: Authorization-Refresh|(access|refresh)TokenExpirationTime: [0-9]+|base-url: https://apis\.data\.go\.kr/B551011/KorService2)\s*$'
leaked="$(tr -d '\r' < src/main/resources/application.yml | grep -niE "$SENSITIVE" \
  | while IFS= read -r line; do grep -qE "$SAFE" <<< "${line#*:}" || echo "application.yml:${line%%:*}"; done)"
# .env.example: 값이 있어도 되는 이름만 정해 두고, 나머지는 주석 처리한 줄까지 비어 있어야 한다
leaked+=$'\n'"$(tr -d '\r' < .env.example | grep -nE '^[# ]*[A-Za-z_]+ *=.*[^[:space:]]' \
  | grep -vE '^[0-9]+:((SWAGGER_ENABLED|SHOW_SQL)=true|DB_URL=jdbc:mysql://localhost:3306/goOrNotDev\?[A-Za-z0-9=&/_-]*)$' \
  | sed -E 's/^([0-9]+):.*/.env.example:\1/' || true)"
if grep -qiE '[?&](password|user)=' .env.example; then leaked+=$'\n.env.example:DB_URL'; fi

if [ -n "${leaked//[[:space:]]/}" ]; then
  echo "::error::커밋된 설정에 실제 값이 있습니다. 이미 push 했다면 값을 교체하세요. (파일:줄)"
  echo "$leaked"
  exit 1
fi

echo "비밀 파일 없음"
