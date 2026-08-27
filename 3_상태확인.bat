@echo off
chcp 65001 >nul
cd /d "%~dp0"
title 우송대 풀리 LXP 매뉴얼 - 배포 상태 확인

echo ============================================================
echo   GitHub Pages 배포 상태
echo ============================================================
echo.

echo [저장소]
gh repo view yunday-teacher/wsu-lxp-guide --json name,visibility,url
echo.

echo [Pages 상태]
gh api repos/yunday-teacher/wsu-lxp-guide/pages -q .status
gh api repos/yunday-teacher/wsu-lxp-guide/pages -q .html_url
echo.

echo [최근 배포 이력]
gh api repos/yunday-teacher/wsu-lxp-guide/pages/builds -q .[0].status
gh api repos/yunday-teacher/wsu-lxp-guide/pages/builds -q .[0].created_at
echo.

echo ------------------------------------------------------------
echo   Pages 상태가 built 이면 정상입니다.
echo   building 이면 1분 뒤 다시 실행해 보세요.
echo ------------------------------------------------------------
echo.
pause
