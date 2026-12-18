@echo off
setlocal
cd /d "%~dp0"
title AU-LAB - Install
echo.
echo  AU-LAB installer
echo  ----------------
where node >nul 2>nul
if errorlevel 1 goto nonode
node scripts\check-node.js
if errorlevel 1 goto end
echo.
echo  Installing libraries (needs internet, about a minute)...
echo.
call npm install
if errorlevel 1 goto failed
echo.
echo  Done! Now double-click  start.bat  to run AU-LAB.
goto end

:nonode
echo.
echo  Node.js was not found on this computer.
echo  1. Download "Node.js 22 LTS" from https://nodejs.org  (accept the default options)
echo  2. Close this window, then double-click install.bat again.
goto end

:failed
echo.
echo  The install did not finish. See "Troubleshooting" in README.md.
echo  (Common fixes: check your internet connection; make sure the folder is not inside OneDrive.)

:end
echo.
pause
