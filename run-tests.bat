@echo off
setlocal
cd /d "%~dp0"
title AU-LAB - Tests
echo.
echo  Running the automated tests (about 15-30 seconds)...
echo.
call npm test
echo.
pause
