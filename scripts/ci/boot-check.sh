#!/usr/bin/env bash
# jar 를 실제 DB 에 붙여 띄우고 응답을 확인한다. 사용법: boot-check.sh <jar>
set -euo pipefail

JAR="$1"
BASE="http://127.0.0.1:8081"
LOG="$(mktemp)"

SERVER_PORT=8081 java -jar "$JAR" \
  --spring.config.additional-location=file:src/test/resources/application-test.yml > "$LOG" 2>&1 &
PID=$!
trap 'kill "$PID" 2>/dev/null || true' EXIT

fail() {
  echo "::error::$1"
  tail -n 80 "$LOG"
  exit 1
}

for _ in $(seq 1 60); do
  kill -0 "$PID" 2>/dev/null || fail "앱이 기동 중에 종료됐습니다."
  curl -fsS -o /dev/null "$BASE/app" 2>/dev/null && break
  sleep 2
done

curl -fsS "$BASE/app" | grep -q '<div id="root"' || fail "/app 이 React 화면을 내려주지 않습니다."
curl -fsS "$BASE/api/region/list?keyword=%EC%A2%85%EB%A1%9C" > /dev/null || fail "지역 검색 API 가 응답하지 않습니다."
code="$(curl -s -o /dev/null -w '%{http_code}' "$BASE/api/user/list")"
[ "$code" = "401" ] || fail "비로그인 /api/user/list 가 401 이 아니라 $code 입니다."

echo "기동 확인 완료"
