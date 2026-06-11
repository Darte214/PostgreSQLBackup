@echo off
title Деинсталлятор PostgreSQL Backup System
echo =======================================
echo   Удаление PostgreSQL Backup System
echo =======================================
echo.

:: Удаляем программу
del "%ProgramFiles%\PostgreSQLBackup\PostgreSQLBackup.exe" 2>nul
rmdir "%ProgramFiles%\PostgreSQLBackup" 2>nul

:: Удаляем ярлык
del "%UserProfile%\Desktop\PostgreSQL Backup.lnk" 2>nul

:: Удаляем из меню Пуск
rmdir "%AppData%\Microsoft\Windows\Start Menu\Programs\PostgreSQL Backup" 2>nul

echo.
echo =======================================
echo   Удаление завершено!
echo =======================================
timeout /t 3 >nul