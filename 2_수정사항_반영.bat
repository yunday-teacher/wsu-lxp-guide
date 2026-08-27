@echo off
chcp 65001 >nul
cd /d "%~dp0"
title 우송대 풀리 LXP 매뉴얼 - 수정사항 반영

echo ============================================================
echo   수정한 내용을 공개 사이트에 반영합니다
echo ============================================================
echo.

git add -A
git -c user.email="yunday@pulleymath.com" -c user.name="yunday-teacher" commit -m "매뉴얼 수정"
if errorlevel 1 (
  echo.
  echo 바뀐 내용이 없습니다. 그대로 종료합니다.
  echo.
  pause
  exit /b 0
)

git push
if errorlevel 1 (
  echo.
  echo *** 업로드 실패. 위 메시지를 확인하세요.
  echo.
  pause
  exit /b 1
)

echo.
echo ============================================================
echo   반영 완료
echo ============================================================
echo.
echo 1~2분 뒤 아래 주소에서 확인하세요.
echo   https://yunday-teacher.github.io/wsu-lxp-guide/
echo.
echo 화면이 그대로면 브라우저 캐시입니다. Ctrl+F5 로 강력 새로고침하세요.
echo.
pause
