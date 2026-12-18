@echo off
setlocal
cd /d "%~dp0"
title AU-LAB server - keep this window open
where node >nul 2>nul
if errorlevel 1 goto nonode
node scripts\check-node.js
if errorlevel 1 goto end
if not exist node_modules goto needinstall
echo.
echo  Starting AU-LAB. Your browser will open in a few seconds.
echo  Keep this window open while people use the system. Press Ctrl+C to stop.
echo.
start "" /b node scripts\open-browser.js
call npm start
goto end

:nonode
echo.
echo  Node.js was not found. Run install.bat first (it explains what to do).
goto end

:needinstall
echo.
echo  The libraries are not installed yet. Run install.bat first.

:end
echo.
pause
