#!/usr/bin/env bash
# 테스트를 끄거나 지워서 CI 를 통과시키는 변경을 막는다. 사용법: check-test-disabled.sh <base commit>
# 의도한 변경이면 PR 본문에 "ALLOW-TEST-DISABLE: 사유" 한 줄을 쓴다.
set -euo pipefail

BASE="$(git merge-base "$1" HEAD)"
problems=""

added_lines() {
  git diff --unified=0 "$BASE" HEAD -- "$@" | grep -E '^\+' | grep -vE '^\+\+\+' || true
}

count_tests() {
  { git grep -hE '^\s*@(Test|RepeatedTest|ParameterizedTest|TestFactory)\b' "$1" -- src/test || true; } | wc -l
}

report() {
  if [ -n "$2" ]; then
    problems+="[$1]"$'\n'"$2"$'\n'
  fi
}

report "테스트를 끄는 코드" \
  "$(added_lines src/test | grep -E '@(Disabled|Ignore|EnabledIf)|assume(True|False|That)\(' || true)"
report "테스트를 건너뛰는 빌드 설정" \
  "$(added_lines build.gradle .github | grep -E -- '-x +test|skipTests|ignoreFailures|enabled *= *false|(tourapi\.live|kakao\.live|region\.seed)=true' || true)"
report "삭제한 테스트 파일" \
  "$(git diff -M --diff-filter=D --name-only "$BASE" HEAD -- src/test/java)"

before="$(count_tests "$BASE")"
after="$(count_tests HEAD)"
if [ "$after" -lt "$before" ]; then
  report "테스트 개수 감소" "$before -> $after"
fi

if [ -z "$problems" ]; then
  echo "이상 없음 (테스트 메서드 $before -> $after)"
  exit 0
fi

echo "$problems"

reason="$(grep -oE 'ALLOW-TEST-DISABLE: *[^[:space:]].*' <<< "${PR_BODY:-}" | head -n 1 || true)"
if [ -n "$reason" ]; then
  echo "::warning::예외로 통과합니다. $reason"
  exit 0
fi

echo "::error::테스트를 끄거나 지운 변경이 있습니다. 의도한 것이면 PR 본문에 'ALLOW-TEST-DISABLE: 사유'를 쓰고 이 작업을 다시 실행하세요."
exit 1
