@echo off
setlocal
cd /d "%~dp0"
title AU-LAB - Backup
echo.
echo  Creating a verified backup of the database...
echo.
call npm run db:backup
echo.
echo  Backups are saved in the data\backups folder. Copy them to a USB drive or another computer regularly.
echo.
pause
