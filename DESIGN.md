---
name: 갈래 말래
description: 지도에 펜을 던져 걸린 곳으로 떠나는 즉흥 여행 수첩
colors:
  paper: "#F1EFE8"
  page-white: "#FFFFFF"
  paper-sunken: "#FAF9F5"
  rule-line: "#DAD7CE"
  rule-line-strong: "#B7B4AA"
  ink: "#2C2C2A"
  ink-muted: "#5F5E5A"
  ink-subtle: "#8B8980"
  sea-blue: "#185FA5"
  sea-blue-deep: "#124B83"
  sea-blue-mist: "#E6F1FB"
  hobak-yeot: "#854F0B"
  hobak-yeot-cream: "#FAEEDA"
  hobak-yeot-cream-deep: "#F3E2C6"
  stamp-red: "#B42318"
  stamp-red-deep: "#912016"
  stamp-red-wash: "#FDECEA"
  pine-green: "#1B6B3A"
typography:
  wordmark:
    fontFamily: "Jua, Pretendard Variable, sans-serif"
    fontSize: "1.22rem"
    fontWeight: 400
    letterSpacing: "0em"
  headline:
    fontFamily: "Pretendard Variable, Pretendard, -apple-system, Apple SD Gothic Neo, Malgun Gothic, sans-serif"
    fontSize: "1.5rem"
    fontWeight: 800
    letterSpacing: "-0.02em"
  title:
    fontFamily: "Pretendard Variable, Pretendard, -apple-system, Apple SD Gothic Neo, Malgun Gothic, sans-serif"
    fontSize: "1.4rem"
    fontWeight: 800
    letterSpacing: "-0.02em"
  item-title:
    fontFamily: "Pretendard Variable, Pretendard, -apple-system, Apple SD Gothic Neo, Malgun Gothic, sans-serif"
    fontSize: "0.95rem"
    fontWeight: 700
    letterSpacing: "-0.01em"
  body:
    fontFamily: "Pretendard Variable, Pretendard, -apple-system, Apple SD Gothic Neo, Malgun Gothic, sans-serif"
    fontSize: "15px"
    fontWeight: 450
    lineHeight: 1.55
    letterSpacing: "-0.003em"
  label:
    fontFamily: "Pretendard Variable, Pretendard, -apple-system, Apple SD Gothic Neo, Malgun Gothic, sans-serif"
    fontSize: "0.8rem"
    fontWeight: 600
  caption:
    fontFamily: "Pretendard Variable, Pretendard, -apple-system, Apple SD Gothic Neo, Malgun Gothic, sans-serif"
    fontSize: "0.72rem"
    fontWeight: 450
rounded:
  sm: "8px"
  md: "12px"
  lg: "20px"
  full: "999px"
spacing:
  "1": "4px"
  "2": "8px"
  "3": "12px"
  "4": "16px"
  "5": "20px"
  "6": "24px"
  "8": "32px"
  "10": "40px"
components:
  button-throw:
    backgroundColor: "{colors.hobak-yeot-cream}"
    textColor: "{colors.hobak-yeot}"
    rounded: "{rounded.md}"
    height: "52px"
    width: "100%"
  button-throw-hover:
    backgroundColor: "{colors.hobak-yeot-cream-deep}"
  button-primary:
    backgroundColor: "{colors.sea-blue}"
    textColor: "{colors.page-white}"
    rounded: "{rounded.md}"
    padding: "12px 18px"
  button-primary-hover:
    backgroundColor: "{colors.sea-blue-deep}"
  button-ghost:
    backgroundColor: "{colors.page-white}"
    textColor: "{colors.ink}"
    rounded: "{rounded.md}"
    padding: "12px 18px"
  button-danger:
    backgroundColor: "{colors.stamp-red-wash}"
    textColor: "{colors.stamp-red}"
    rounded: "{rounded.md}"
    padding: "12px 18px"
  input:
    backgroundColor: "{colors.page-white}"
    textColor: "{colors.ink}"
    rounded: "{rounded.md}"
    padding: "11px 14px"
  segment-active:
    backgroundColor: "{colors.hobak-yeot-cream}"
    textColor: "{colors.hobak-yeot}"
    rounded: "{rounded.sm}"
    height: "40px"
  place-card:
    backgroundColor: "{colors.page-white}"
    textColor: "{colors.ink}"
    rounded: "{rounded.md}"
    padding: "12px"
  category-tile:
    backgroundColor: "{colors.page-white}"
    textColor: "{colors.ink}"
    rounded: "{rounded.md}"
    height: "92px"
  icon-button:
    backgroundColor: "{colors.page-white}"
    textColor: "{colors.ink-muted}"
    rounded: "{rounded.full}"
    size: "40px"
  badge:
    backgroundColor: "{colors.sea-blue-mist}"
    textColor: "{colors.sea-blue}"
    rounded: "{rounded.full}"
  tabbar:
    backgroundColor: "{colors.page-white}"
    textColor: "{colors.ink-subtle}"
    height: "58px"
  modal-panel:
    backgroundColor: "{colors.page-white}"
    textColor: "{colors.ink}"
    rounded: "{rounded.lg}"
---

# Design System: 갈래 말래

## Overview

**Creative North Star: "여행자의 수첩, 그리고 던진 펜"**

갈래 말래는 여행자가 들고 다니는 수첩처럼 보인다. 미색 종이(paper) 위에 흰 페이지 면을 얹고, 구획은 그림자가 아니라 가는 괘선(1px rule-line)으로 나눈다. 글씨는 진한 먹색 한 가지이고, 강조는 두 가지 색으로만 한다. 바다 파랑은 길과 안내를 맡고, 호박엿 주황은 "던진다", "간다" 같은 결심의 순간을 맡는다. 앱 이름만 둥글고 말을 거는 주아체로 쓰고, 나머지는 모두 Pretendard로 또박또박 쓴다.

수첩 안에서 단 하나 움직이는 것이 **던지기**다. 지도 위로 펜을 던지고, 펜이 꽂힌 곳으로 떠난다. 이 장면이 서비스의 심장이고, 모션은 여기에만 힘을 준다. 지금은 확정 지점에 카카오맵 기본 마커가 놓이기만 하고 던지는 연출이 없다. 펜이 날아가 지도에 꽂히는 연출을 넣는 것이 확정된 다음 방향이다. 그 연출은 기능(결과 발표)이고 장식이 아니다. 같은 이유로 결과는 잭팟이 아니라 담담한 "꽂힘"으로 보여 준다.

수첩이라는 비유는 앞으로의 확장에도 쓴다. 다녀온 곳에 개인 기록을 남기고, 날짜로 묶고, 지도에 핀으로 박아 두는 기능이 나오면 같은 종이·괘선·잉크 문법 안에서 만든다. 대형 여행 앱(배너, 할인 뱃지, 가득 찬 카드 그리드)과 카지노식 연출(슬롯머신, 번쩍이는 코인, 팡파르)은 이 세계가 아니다.

**Key Characteristics:**
- 미색 종이 바탕에 흰 페이지 면을 얹고, 가는 괘선으로 구획한다
- 강조색은 바다 파랑(안내)과 호박엿(결심) 두 가지뿐이다
- 그림자는 떠 있는 것(모달, 토스트)에만 쓴다
- 모바일 한 칼럼(본문 최대 480px)이고, 엄지가 닿는 하단에 행동을 모은다
- 움직임은 던지기에 집중하고, 나머지는 0.15초 색 전환 정도로 조용하다

## Colors

따뜻한 미색 종이 위에 먹색 글씨를 쓰고, 두 가지 색 잉크로만 표시하는 팔레트다.

### Primary
- **바다 파랑** (#185FA5): 길과 안내의 색이다. 확인·로그인·다시 던지기 같은 기본 버튼, 활성 탭, 링크, 카테고리 아이콘, 간 곳 개수 배지, 포커스 링에 쓴다. 누르면 바다 파랑 깊은색(#124B83)으로 짙어진다.
- **바다 안개** (#E6F1FB): 바다 파랑의 옅은 바탕이다. 배지 바탕, 지도 영역과 썸네일 자리 채움, 입력칸 포커스 헤일로, 모달 안내 상자에 쓴다.

### Secondary
- **호박엿** (#854F0B): 결심의 색이다. 던지기 버튼, 던지기 횟수(1/3/5) 선택 상태, 카드 확인 시트의 "여기로 갈래"에만 쓴다. 항상 호박엿 크림(#FAEEDA) 바탕 위의 글자색으로 쓰고, 호버하면 바탕이 #F3E2C6으로 짙어진다.

### Tertiary
- **도장 빨강** (#B42318): 오류, 필수 표시(*), 위험 버튼, 그리고 켜진 하트(찜)에 쓴다. 옅은 바탕은 #FDECEA다.
- **솔잎 초록** (#1B6B3A): 성공 토스트 바탕에만 쓴다.

### Neutral
- **종이** (#F1EFE8): 앱 전체 바탕이다.
- **흰 페이지** (#FFFFFF): 카드, 타일, 목록 행, 입력칸, 탭바, 모달 면이다.
- **눌린 종이** (#FAF9F5): 비활성 입력칸, 메뉴 호버, 그리고 데스크톱에서 앱 칼럼의 바탕이다.
- **괘선** (#DAD7CE) / **진한 괘선** (#B7B4AA): 테두리와 구분선이다. 진한 괘선은 입력칸·고스트 버튼 테두리와 호버 테두리에 쓴다.
- **먹** (#2C2C2A) / **흐린 먹** (#5F5E5A) / **옅은 먹** (#8B8980): 본문, 보조 글, 캡션·비활성 탭 순서다.

### Named Rules
**The Two Inks Rule.** 강조색은 바다 파랑과 호박엿 두 가지뿐이다. 새 화면에 세 번째 강조색이 필요해 보이면, 그 요소가 "안내"인지 "결심"인지부터 다시 묻는다.

**The Decision Is Amber Rule.** 호박엿은 되돌리기 어려운 결심(던지기, 여기로 갈래)에만 쓴다. 일반 확인 버튼에 호박엿을 쓰면 결심의 무게가 흐려진다.

## Typography

**Wordmark Font:** Jua(주아체, 폴백은 Pretendard). 획 끝이 둥글어 "갈래? 말래?" 하고 말을 거는 느낌이다. **앱 이름 한 곳에만** 쓴다.
**Body Font:** Pretendard Variable(폴백 Pretendard → Apple SD Gothic Neo → Malgun Gothic). 가변 폰트라 본문 굵기를 450으로 둔다. 400은 폰에서 얇고 500은 무겁다.

### Hierarchy
- **Headline** (800, 1.5rem, -0.02em): 모달 제목. 던지기 결과의 지역명처럼 한 화면의 결론을 말한다. 통계 숫자(마이페이지)도 같은 크기·굵기를 쓴다.
- **Title** (800, 1.4rem, -0.02em): 페이지 머리 제목. 상단 바 제목은 이보다 작은 700, 1rem이다.
- **Item Title** (700, 0.95rem, -0.01em): 장소 카드 이름(최대 2줄), 목록 행, 카드 블록 제목.
- **Body** (450, 15px, 1.55): 본문. 처리방침 같은 긴 글은 0.86rem, 줄간격 1.75로 둔다.
- **Label** (600, 0.8rem): 입력칸 라벨, 그룹 라벨, 탭 라벨(0.68rem).
- **Caption** (450, 0.72rem): 카드 메타, 푸터, 출처 표기.

### Named Rules
**The One Voice Rule.** 주아체는 앱 이름에만 쓴다. 버튼이나 제목에 주아체를 쓰면 글자 구분이 뭉개지고, 이름이 가진 말투도 흔해진다.

**The 16px Input Rule.** 입력칸 글자는 16px 아래로 내리지 않는다. iOS가 자동 확대를 한다.

## Layout

모바일 한 칼럼이다. 본문 폭은 최대 480px(`--content-width`)이고, 좌우 16px, 위 24px 여백으로 시작한다. 간격은 4px 단위 척도(4·8·12·16·20·24·32·40)만 쓴다.

- **헤더** 56px(+상단 안전영역), 종이색 88% 반투명에 8px 블러를 깐다. **탭바** 58px(+하단 안전영역), 3칸 그리드다. **하단 고정 CTA** 52px이고, 탭바가 있으면 그 위에 붙는다. 본문 하단 여백은 `:has(.cta)`로 CTA·탭바 높이만큼 자동으로 늘린다.
- **카드 화면**: 장소 카드 3장을 스크롤 없이 한 화면에 둔다(가로형, 썸네일 88px). **지도 무대**는 3:4 비율에 최대 52dvh다. **카테고리 타일**은 2열 그리드, 간격 12px이다.
- **브레이크포인트**: 560px부터 모달이 하단 시트에서 가운데 패널로 바뀐다. 720px부터는 앱 전체가 520px 칼럼으로 가운데 서고, 바탕은 눌린 종이, 좌우에 괘선을 긋는다. 폰 베젤은 흉내 내지 않는다.
- 높이는 `100dvh`(폴백 `100vh`)를 쓰고, 노치와 홈 인디케이터는 `env(safe-area-inset-*)`로 비킨다.

### Named Rules
**The Thumb Zone Rule.** 화면의 주 행동(던지기, 여기로 갈래)은 하단 고정 CTA나 하단 시트에 둔다. 헤더는 엄지가 가장 안 닿는 자리라 이동 수단을 두지 않는다.

## Elevation & Depth

거의 평평하다. 깊이는 종이(#F1EFE8) → 흰 페이지(#FFFFFF)의 명도 차와 1px 괘선으로 만든다. 그림자는 실제로 떠 있는 것에만 쓴다.

**Shadow Vocabulary:**
- **sm** (`0 1px 2px rgba(44,44,42,.06)`): 레거시 `.card` 블록에만 쓰는 가장 얕은 그림자.
- **md** (`0 4px 16px rgba(44,44,42,.08)`): 모달 패널과 토스트. 화면 위에 실제로 떠 있는 층.
- **모달 막** (`rgba(44,44,42,.45)`): 모달 뒤를 덮는 먹색 반투명 막.

### Named Rules
**The Paper Doesn't Float Rule.** 카드·타일·목록 행에는 그림자를 넣지 않는다. 호버는 그림자 대신 테두리를 진한 괘선으로 바꿔 표시한다.

## Shapes

모서리는 네 단계다. 8px(작은 칩, 세그먼트, 썸네일, 안내 상자), 12px(버튼, 입력칸, 카드, 타일, 목록 행), 20px(모달 패널, 지도 무대, 레거시 카드 블록), 999px(아이콘 버튼, 배지, 뒤로가기). 테두리는 늘 1px이고, 2px은 포커스 링에만 쓴다.

## Components

### Buttons
**결심은 크게, 나머지는 단정하게.**
- **던지기 (`btn--accent btn--lg btn--block`)**: 호박엿 크림 바탕에 호박엿 글자, 높이 52px, 폭 100%, 모서리 12px, 600 굵기. 메인 화면에서 가장 강한 요소이고, 카드 확인 시트의 "여기로 갈래"도 같은 버튼이다.
- **Primary (`btn--primary`)**: 바다 파랑 바탕에 흰 글자, 패딩 12px 18px, 700 굵기. 호버 시 #124B83.
- **Ghost (`btn--ghost`)**: 흰 바탕, 진한 괘선 테두리, 먹 글자. 호버하면 테두리가 흐린 먹으로 바뀐다. 갈래/말래 모달의 "말래"와 "검색으로"에 쓴다.
- **Danger (`btn--danger`)**: 도장 빨강 옅은 바탕에 빨강 글자.
- **Text (`btn--text`)**: 바탕 없는 바다 파랑 글자이고, 호버 시 밑줄.
- **상태**: 비활성 불투명도 .55. 로딩(`is-loading`)이면 글자를 숨기고 16px 회전 원(0.6초)을 띄운다. 전환은 0.15초, `cubic-bezier(.22,.61,.36,1)`.

### Segment (던지기 횟수)
높이 40px, 모서리 8px, 진한 괘선 테두리, 500 굵기. 선택된 칸은 호박엿 크림 바탕에 호박엿 글자다. 던지기와 같은 "결심" 계열이다.

### Place Card (시그니처)
**세 장을 한눈에 비교하는 가로형 카드.** 흰 바탕, 괘선 테두리, 모서리 12px, 패딩 12px. 왼쪽에 88px 정사각 썸네일(모서리 8px, 빈 자리는 바다 안개)을 두고, 가운데에 이름(최대 2줄)·주소(1줄 말줄임)·메타, 아래쪽에 액션 줄을 둔다. 카드 전체가 하나의 투명 버튼(`place-card__pick`)이라 본체를 누르면 확인 시트가 뜬다. 하트와 리롤은 그 위에 따로 눌리는 40px 원형 아이콘 버튼이다. 호버 시 테두리만 진해진다.

### Icon Button
40px 원형, 흰 바탕, 괘선 테두리, 흐린 먹 아이콘. 하트가 켜지면(`icon-btn--heart.is-on`) 테두리와 아이콘이 도장 빨강으로 바뀐다.

### Category Tile
2열 그리드의 92px 높이 타일이다. 흰 바탕, 괘선, 모서리 12px, 가운데에 바다 파랑 아이콘과 0.85rem/600 라벨을 둔다. 오른쪽 위에 간 곳 수를 바다 파랑 원형 배지(20px)로 표시한다. 호버하면 테두리가 바다 파랑이 되고, 누르면 0.98로 살짝 눌린다.

### Inputs
흰 바탕, 진한 괘선 테두리, 모서리 12px, 패딩 11px 14px, 글자 16px. 포커스되면 테두리가 바다 파랑이 되고 3px 바다 안개 헤일로가 둘린다. 오류(`is-invalid`)면 테두리가 도장 빨강, 헤일로는 빨강 옅은색이고, 아래에 0.75rem 빨강 오류 문구가 뜬다. 비활성은 눌린 종이 바탕이다.

### Navigation
- **탭바**: 흰 바탕, 위쪽 괘선, 3칸(던지기·내 여행·마이). 비활성은 옅은 먹, 활성은 바다 파랑이다. 아이콘 아래에 0.68rem/600 라벨을 둔다. 로그인·가입·카드 화면에서는 감춘다.
- **상단 바**: 40px 원형 뒤로가기, 1rem/700 제목, 오른쪽에 보조 정보를 두고, 아래에 괘선을 긋는다.
- **헤더**: 로고 마크(28px)와 주아체 앱 이름.

### Rows, Menu, Badge, Stat
- **목록 행**: 흰 바탕, 괘선, 모서리 12px. 제목 0.95rem/600, 메타 0.78rem 흐린 먹, 오른쪽 화살표는 옅은 먹이다.
- **메뉴**: 한 덩어리 흰 면 안에 52px 줄을 쌓고, 줄 사이를 괘선으로 나눈다. 호버하면 눌린 종이 바탕이 된다.
- **배지**: 바다 안개 바탕, 바다 파랑 0.74rem/600, 알약 모양.
- **통계**: 흰 면에 1.5rem/800 숫자와 0.76rem 옅은 먹 라벨.

### Modal / Sheet
폭이 560px보다 좁으면 하단 시트, 넓으면 가운데 패널이다. 흰 면, 모서리 20px, md 그림자, 먹색 45% 막을 깐다. 순서는 위에서부터 0.78rem 옅은 먹 머리말 → 1.5rem/800 제목(지역명) → 흐린 먹 설명 → 바다 안개 안내 상자 → 버튼 줄이다.

### Toast
화면 아래 가운데, 최대 400px, 먹 바탕 흰 글자, 모서리 12px, md 그림자. 성공은 솔잎 초록, 오류는 도장 빨강이다. 0.22초 동안 8px 아래에서 떠오르며 들어오고, 0.18초 동안 내려가며 사라진다.

### Focus
키보드 포커스(`:focus-visible`)에만 2px 바다 파랑 외곽선을 그린다.

## Do's and Don'ts

### Do:
- **Do** 구획은 1px 괘선(#DAD7CE)과 종이(#F1EFE8) / 흰 페이지(#FFFFFF)의 명도 차로 나눈다.
- **Do** 던지기와 "여기로 갈래"는 호박엿 크림(#FAEEDA) 바탕에 호박엿(#854F0B) 글자, 52px 높이로 화면 하단에 둔다.
- **Do** 카드 세 장은 가로형(썸네일 88px)으로 스크롤 없이 한 화면에 담는다.
- **Do** 터치 대상은 40px 이상, 입력칸 글자는 16px 이상으로 둔다.
- **Do** 던지기 결과는 지도 위로 펜이 날아가 꽂히는 장면으로 보여 준다. 이 연출이 서비스의 유일한 큰 움직임이다.
- **Do** TourAPI 데이터를 보여 주는 화면에는 캡션 크기로 ⓒ한국관광공사 출처를 남긴다.
- **Do** 개인 기록, 날짜 묶음, 지도 핀 같은 수첩형 기능을 추가할 때도 같은 종이·괘선·두 잉크 문법을 쓴다.

### Don't:
- **Don't** 대형 여행 앱을 흉내 내지 않는다. 프로모션 배너, 할인·특가 뱃지, 꽉 찬 상품 카드 그리드는 쓰지 않는다.
- **Don't** 카지노·도박 연출을 쓰지 않는다. 슬롯머신 릴, 번쩍이는 코인, 잭팟 팡파르, 무지개 하이라이트는 금지다. 랜덤의 긴장감은 갈래/말래의 선택으로 만든다.
- **Don't** 카드·타일·목록 행에 그림자를 넣지 않는다. 그림자는 모달과 토스트(`0 4px 16px rgba(44,44,42,.08)`)에만 쓴다.
- **Don't** 세 번째 강조색을 만들지 않는다. 도장 빨강은 오류·위험·찜 표시에만, 솔잎 초록은 성공 토스트에만 쓴다.
- **Don't** 주아체를 앱 이름 밖에서 쓰지 않는다.
- **Don't** 지역 검색을 던지기와 같은 급으로 키우지 않는다. 작은 텍스트 링크(0.8rem, 옅은 먹)로만 둔다.
- **Don't** 장식용 애니메이션을 넣지 않는다. 0.15초 색·테두리 전환과 던지기 연출 외의 움직임은 기능이 있어야 한다.
