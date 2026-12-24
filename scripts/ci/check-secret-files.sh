#!/usr/bin/env bash
# 비밀값이 담기는 이름의 파일이 추적되고 있으면 실패한다.
set -euo pipefail

PATTERN='(^|/)(\.env(\..+)?|.+\.env|.+\.pem|.+\.key|.+\.p12|.+\.jks|API_key\.txt|accessKeys\.csv|service-account.*\.json|application(-.+)?\.(yml|yaml|properties))$'
# 가짜 값만 담은 파일
ALLOWED='(^|/)\.env\.example$|^src/test/resources/application-test\.yml$'

found="$(git -c core.quotePath=false ls-files | grep -E "$PATTERN" | grep -vE "$ALLOWED" || true)"

if [ -n "$found" ]; then
  echo "::error::비밀값이 담기는 파일이 저장소에 있습니다. 이미 push 했다면 값을 교체하세요."
  echo "$found"
  exit 1
fi

echo "비밀 파일 없음"
