#!/usr/bin/env bash
# jar 를 실제 DB 에 붙여 띄우고 응답을 확인한다. 사용법: boot-check.sh <jar>
set -euo pipefail

JAR="$1"
BASE="http://127.0.0.1:8081"
LOG="$(mktemp)"

# 운영처럼 jar 안의 application.yml 과 환경 변수만으로 띄운다. 이름이 하나라도 빠지면 기동에 실패한다
DB_URL="$TEST_DB_URL" DB_USERNAME="$TEST_DB_USERNAME" DB_PASSWORD="$TEST_DB_PASSWORD" \
JWT_SECRET="$(printf 'dummy%.0s' $(seq 1 20))" TOURAPI_SERVICE_KEY=dummy KAKAO_REST_API_KEY=dummy \
  java -jar "$JAR" > "$LOG" 2>&1 &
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

# Swagger 는 켜라고 하지 않으면 꺼져 있어야 한다
code="$(curl -s -o /dev/null -w '%{http_code}' "$BASE/v3/api-docs")"
[ "$code" != "200" ] || fail "API 문서(/v3/api-docs)가 열려 있습니다."

echo "기동 확인 완료"
