@echo off
title Установщик PostgreSQL Backup System
echo =======================================
echo   PostgreSQL Backup System
echo =======================================
echo.

:: Создаём папку в Program Files
mkdir "%ProgramFiles%\PostgreSQLBackup" 2>nul

:: Копируем программу
copy "%~dp0PostgreSQLBackup.exe" "%ProgramFiles%\PostgreSQLBackup\" /y

:: Создаём ярлык на рабочем столе
echo Создание ярлыка...
powershell -Command "$WshShell = New-Object -comObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%UserProfile%\Desktop\PostgreSQL Backup.lnk'); $Shortcut.TargetPath = '%ProgramFiles%\PostgreSQLBackup\PostgreSQLBackup.exe'; $Shortcut.Save()"

:: Добавляем в меню Пуск
mkdir "%AppData%\Microsoft\Windows\Start Menu\Programs\PostgreSQL Backup" 2>nul
copy "%~dp0PostgreSQLBackup.exe" "%AppData%\Microsoft\Windows\Start Menu\Programs\PostgreSQL Backup\" /y

echo.
echo =======================================
echo   Установка завершена!
echo   Ярлык на рабочем столе
echo =======================================
timeout /t 3 >nul