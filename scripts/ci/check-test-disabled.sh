#!/usr/bin/env bash
# 테스트를 끄거나 지워서 CI 를 통과시키는 변경을 막는다. 사용법: check-test-disabled.sh <base commit>
# 의도한 변경이면 PR 본문에 "ALLOW-TEST-DISABLE: 사유" 한 줄을 줄 맨 앞부터 쓴다.
set -euo pipefail

BASE="$(git merge-base "$1" HEAD)"
problems=""

added_lines() {
  git diff --unified=0 "$BASE" HEAD -- "$@" | grep -E '^\+' | grep -vE '^\+\+\+' || true
}

# 테스트 메서드 이름 목록. 개수만 세면 진짜 테스트를 지우고 빈 테스트를 넣어도 통과한다
test_names() {
  { git grep -hE '^\s*@(Test|RepeatedTest|ParameterizedTest|TestFactory)\b|^\s*(public |private |protected )?[A-Za-z<>]+ [A-Za-z0-9_]+\(.*\{' "$1" -- src/test || true; } \
    | awk '/@(Test|RepeatedTest|ParameterizedTest|TestFactory)/ { t = 1; next }
           t { sub(/\(.*/, ""); print $NF; t = 0 }' | sort
}

report() {
  if [ -n "$2" ]; then
    problems+="[$1]"$'\n'"$2"$'\n'
  fi
}

report "테스트를 끄는 코드" \
  "$(added_lines src/test | grep -E '@([A-Za-z.]+\.)?(Disabled|Enabled|Ignore)|assum(e|ing)[A-Z][A-Za-z]*\(|Assumptions\.' || true)"
report "테스트를 건너뛰는 빌드 설정" \
  "$(added_lines build.gradle .github | grep -E -- '-x +test|skipTests|ignoreFailures|enabled *= *false|onlyIf|excludeTags|exclude |(tourapi\.live|kakao\.live|region\.seed)=true' || true)"
report "삭제한 테스트 파일" \
  "$(git diff -M --diff-filter=D --name-only "$BASE" HEAD -- src/test/java)"

report "사라진 테스트 메서드 (이름을 바꾼 것도 여기 나온다)" \
  "$(comm -23 <(test_names "$BASE") <(test_names HEAD))"

guarded="$(git diff --diff-filter=MD --name-only "$BASE" HEAD -- .github scripts/ci build.gradle)"
if [ -n "$guarded" ]; then
  echo "::warning::검사 설정이 바뀌었습니다. 머지 전에 직접 확인하세요: $(tr '\n' ' ' <<< "$guarded")"
fi

if [ -z "$problems" ]; then
  echo "이상 없음 (테스트 메서드 $(test_names "$BASE" | wc -l) -> $(test_names HEAD | wc -l))"
  exit 0
fi

echo "$problems"

reason="$(grep -oE '^ALLOW-TEST-DISABLE: *[^[:space:]].*' <<< "${PR_BODY:-}" | head -n 1 || true)"
if [ -n "$reason" ]; then
  echo "::warning::예외로 통과합니다. $reason"
  exit 0
fi

echo "::error::테스트를 끄거나 지운 변경이 있습니다. 의도한 것이면 PR 본문에 'ALLOW-TEST-DISABLE: 사유'를 쓰고 이 작업을 다시 실행하세요."
exit 1
