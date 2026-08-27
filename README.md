# 우송대학교 × 풀리 LXP 매뉴얼

교수자용 풀리 LXP 사용 매뉴얼 정적 사이트. 허브 1 + 매뉴얼 1종.

## 구성

```
index.html           허브
faculty-basic.html   기본 사용법 (교수자)  12개 장 · 스크린샷 26
assets/style.css     공용 디자인 (풀리 퍼플 #6D5FF3) — 서울여대 매뉴얼과 동일
assets/favicon.svg
images/faculty/      본문 스크린샷 26장
images/hero/         상단 배너 (아직 비어 있음)
```

## 로컬에서 보기

```bash
python -m http.server 5200 --directory 우송대_풀리LXP_매뉴얼
```

`.claude/launch.json` 에 `wsu-lxp-manual` 로도 등록해 두었습니다.

> **CSS·HTML을 고친 뒤 화면이 그대로면 브라우저 캐시입니다.** Ctrl+F5 로 강력 새로고침하거나
> 주소에 `?v=2` 를 붙여 확인하세요.

## 배포

| 파일 | 언제 쓰나 |
|---|---|
| `1_배포하기.bat` | **처음 한 번.** 저장소 `wsu-lxp-guide` 생성 → 업로드 → Pages 켜기 |
| `2_수정사항_반영.bat` | 내용을 고친 뒤 공개 사이트에 반영 |
| `3_상태확인.bat` | 배포가 됐는지 확인 |

배포 후 주소

- 허브 — `https://yunday-teacher.github.io/wsu-lxp-guide/`
- 기본 사용법 — `https://yunday-teacher.github.io/wsu-lxp-guide/faculty-basic.html`

`gh auth login` 이 되어 있어야 합니다.

## PDF 만들기

`..\우송대_풀리LXP_매뉴얼_PDF\우송대 풀리 LXP 기본 사용법 (교수자).pdf` — A4 29쪽.
1쪽은 배너 + 제목 + 전체 흐름도, 2쪽부터 본문입니다.
`style.css` 의 `@media print` 규칙이 적용되어 상단바·목차·푸터가 빠지고 **장마다 새 페이지**에서
시작합니다. 표가 페이지를 넘어가면 머리글이 반복됩니다.

만드는 방법 — 로컬 서버(5200)를 띄운 상태에서 PowerShell:

```powershell
$chrome = "C:\Program Files\Google\Chrome\Application\chrome.exe"
$tmp = "$env:TEMP\out.pdf"
$a = @("--headless=old","--disable-gpu","--no-sandbox","--no-pdf-header-footer",
       "--user-data-dir=$env:TEMP\cp","--virtual-time-budget=30000",
       "--print-to-pdf=$tmp","http://localhost:5200/faculty-basic.html")
Start-Process -FilePath $chrome -ArgumentList $a -Wait -NoNewWindow
Move-Item $tmp "..\우송대_풀리LXP_매뉴얼_PDF\우송대 풀리 LXP 기본 사용법 (교수자).pdf" -Force
```

**주의 3가지**

1. `Start-Process -Wait` 를 써야 합니다. `& $chrome` 로 호출하면 GUI 앱이라 즉시 반환되고
   파일이 아직 없는 상태로 넘어갑니다.
2. `--print-to-pdf` 경로에 **공백이 있으면 안 됩니다.** PowerShell 5.1 이 인수를 쪼개서
   `Multiple targets are not supported in headless mode` 로 실패합니다.
   공백 없는 임시 경로로 뽑은 뒤 `Move-Item` 하세요.
3. `--user-data-dir` 을 재사용하면 **CSS가 캐시됩니다.** 인쇄 CSS를 고친 뒤에는 그 폴더를
   지우거나 HTML의 `style.css?v=N` 을 올리세요.

> `@media print` 의 `section.doc:first-of-type` 은 `section.flow` 를 가리켜 매칭되지 않습니다.
> 그래서 `section.flow + section.doc` 를 함께 넣어 1장이 1페이지에 이어 붙도록 고쳤습니다.
> **서울여대 매뉴얼(`풀리캠퍼스_매뉴얼\assets\style.css`)에는 이 버그가 그대로 남아 있습니다.**
> 그쪽 PDF도 1페이지가 흐름도까지만 나오고 비어 있을 것입니다.

## 로그인 정보

교수자 · 관리자

| 항목 | 값 |
|---|---|
| 접속 주소 | `https://lxp.pulleycampus.com/auth/sign-in/wsu` |
| 아이디 | 교번 / 사번 |
| 비밀번호 | 교번 / 사번과 동일 (최초 로그인 시에만) |

학생 초기 비밀번호는 **학번**입니다 (계정 대량 생성 모달 안내 기준).

> 학생용 접속 주소는 확인하지 못했습니다. 학생 매뉴얼을 만들 때 확인이 필요합니다.

## 개인정보 마스킹

공개 URL에 올라가므로 스크린샷의 실명을 예시 값으로 **치환**했습니다.
가린 것이 아니라 같은 폰트·색·좌표로 다시 그려 넣어, 화면으로 볼 때 어색하지 않습니다.
**원본 스크린샷으로 되돌리지 마세요.**

| 파일 | 원본 | 치환값 |
|---|---|---|
| `images/faculty/07-professors.png` | 전체 교수 실명 6명 | `교수 A` ~ `교수 F` |
| `images/faculty/13-step1-done.png` | 담당 교수 실명 1명 | `교수 A` |

**그대로 둔 것** — `우송대학교 관리자`(역할명), 강의명 `응용수학1`, 강의코드 `20938`,
테스트 계정 `학생1`~`학생3` 과 학번 `111111`·`22222`·`33333`.
개인 식별 정보가 아니거나 테스트 계정입니다.

> 실제 학생 계정 화면으로 교체하면 마스킹이 필요합니다.

원본 스크린샷은 `C:\Users\양윤서\Pictures\Screenshots\` 에 촬영 시각 순으로 있습니다
(2026-08-27 13:44 ~ 14:04). 배치·마스킹 스크립트는 세션 스크래치패드의
`place_wsu.py` · `place2.py` · `mask.py`.

## 스크린샷 대응표

| 파일 | 장 | 화면 |
|---|---|---|
| `01-login.png` | 1 | 로그인 |
| `04-sidebar.png` | 2 | 사이드바 3개 메뉴 |
| `02-account-list.png` | 3-1 | 계정 관리 → 학생 탭 |
| `03-bulk-create.png` | 3-2 | 학생 계정 대량 생성 |
| `05-classroom-empty.png` | 4 | 내 강의실 (빈 상태) |
| `06-course-info.png` | 4-1 | 강의 기본 정보 |
| `07-professors.png` | 4-2 | 담당/참여 교수 |
| `08-students.png` | 4-3 | 수강 학생 |
| `09-course-created.png` | 4-3 | 개설 완료 |
| `10-course-detail.png` | 5 | 강의 상세 · AI 자료 생성 |
| `11-file-upload.png` | 5-1 | 파일 업로드 |
| `12-step1-progress.png` | 5-2 | STEP 1 생성 중 |
| `13-step1-done.png` | 5-3 | STEP 1 완료 |
| `14-confirm-btn.png` | 5-4 | 강의계획서 확정 버튼 |
| `15-step2-progress.png` | 6 | STEP 2 플랜 구성 중 |
| `16-plan-done.png` | 6 | 주차별 플랜 완성 |
| `17-material-progress.png` | 7 | 학습자료 생성 중 |
| `18-material-done.png` | 7 | 학습자료 생성 완료 |
| `19-concept-edit.png` | 7 | 개념학습 제작 |
| `20-type-intro.png` | 8 | 유형학습 제작 안내 |
| `21-ai-type-modal.png` | 8-1 | AI 유형학습 생성 모달 |
| `22-type-result.png` | 8-2 | 유형학습 문제 결과 |
| `23-check-edit.png` | 8-3 | 개념 CHECK 제작 |
| `24-material-complete.png` | 9 | 제작 완료 · 전체 공개 |
| `25-progress-legend.png` | 10 | 완료 / PASS 의미 |
| `26-progress.png` | 10 | 학습 현황 표 |

## 남은 작업

### 1. 문의처 — 넣지 않기로 정리됨

사용자 요청으로 **문의처를 넣지 않았습니다.** 풀리 고객센터도 빼두었습니다.
나중에 필요해지면 11장 표 아래에 `.note.todo` 블록으로 추가하면 됩니다.

### 2. 배너 — 완료

`images/hero/faculty-basic.png` (2400×1376, 157KB). 사용자가 준 원본
`Downloads\우송대학교_풀리 LXP 활용 메뉴얼.png` (4620×2649) 를 2400px 폭으로 줄인 것입니다.
`index.html` 과 `faculty-basic.html` **양쪽 상단**에 들어가 있습니다.

우송대 브랜드는 **녹색**입니다. 로그인 화면 배경 사진의 파란 오버레이(`#31649E`)는
학교 브랜드색이 아니니 혼동하지 마세요.

배너를 교체할 때는 같은 경로에 덮어쓰면 두 페이지에 함께 반영됩니다.
컨테이너에 `has-hero` 클래스가 붙어 있어야 상단 여백이 맞습니다
(`layout has-hero` / `hub has-hero`).

### 3. 추정으로 쓴 항목

`faculty-basic.html` 하단 주석에 `확인이 필요한 항목` 6건으로 정리해 두었습니다.
(강의 관리 메뉴 · 계정 대량 생성 이력 · 강의 카드 ⋯ 메뉴 · 커스텀 생성 탭 ·
「내 파일 그대로 사용」 동작 · 학생 화면)

**학생 계정이 학교 전체 공용**이라는 점(3장)은 사용자 확인을 받았습니다 —
다른 교수가 등록한 학생도 계정 관리 목록에서 볼 수 있습니다.

### 4. 학생용 매뉴얼

이번 범위 밖입니다. 만들 경우 `index.html` 허브에 카드를 추가하고
`.hub-card .role.student` 클래스를 쓰면 파란색 배지가 붙습니다.
