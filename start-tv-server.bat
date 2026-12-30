@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
cd /d "%~dp0"
title 儿童电视游戏 - 局域网服务器

set "PY="
where py >nul 2>&1
if not errorlevel 1 set "PY=py"
if not defined PY (
  where python >nul 2>&1
  if not errorlevel 1 set "PY=python"
)

if not defined PY (
  echo.
  echo ==========================================================
  echo   找不到 Python，无法启动服务器。
  echo.
  echo   请先在电脑上安装 Python 3（免费）：
  echo     打开浏览器搜索 “Python 官网”，进入官网下载并安装。
  echo     安装时请务必勾选 “Add Python to PATH”。
  echo   安装完成后，重新双击本文件即可。
  echo ==========================================================
  echo.
  pause
  exit /b 1
)

echo.
echo ==========================================================
echo   儿童电视游戏服务器已启动
echo.
echo   电脑本机访问：   http://127.0.0.1:8080
for /f "tokens=2 delims=:" %%i in ('ipconfig ^| findstr /i "IPv4"') do (
  set "IP=%%i"
  set "IP=!IP: =!"
  echo   局域网访问：     http://!IP!:8080
)
echo.
echo   关闭方法：在这个窗口按 Ctrl+C，或直接关闭这个黑窗口。
echo   提示：请让电视和电脑连接同一个 Wi-Fi。
echo ==========================================================
echo.

start "" "http://127.0.0.1:8080"
%PY% -m http.server 8080 --bind 0.0.0.0

echo.
echo 服务器已停止。
pause