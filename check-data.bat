@echo off
setlocal
cd /d "%~dp0"
title AU-LAB - Data check
echo.
echo  Checking that stock counts, assets and requests are consistent...
echo.
call npm run db:check
echo.
pause
