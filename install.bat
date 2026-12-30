@echo off
chcp 65001 >nul
setlocal EnableExtensions
title Scrap Mechanic cheats installer

set "HERE=%~dp0"
set "SRC_LUA=%HERE%Survival\Scripts\game\SurvivalGame.lua"
set "SRC_CBO=%HERE%Cache\Bundle\core_data.cbo"

tasklist /FI "IMAGENAME eq ScrapMechanic.exe" 2>nul | find /I "ScrapMechanic.exe" >nul
if not errorlevel 1 (
  echo.
  echo [ОШИБКА] Scrap Mechanic запущен. Полностью закрой игру и запусти install.bat заново.
  echo.
  pause
  exit /b 1
)

set "GAME="
if not "%~1"=="" set "GAME=%~1"
if not defined GAME (
  echo.
  echo Укажи папку с игрой Scrap Mechanic - туда, где лежит Release\ScrapMechanic.exe
  echo Например: C:\Games\Scrap Mechanic
  echo.
  set /p "GAME=Путь к папке игры: "
)
set "GAME=%GAME:"=%"
if "%GAME%"=="" (
  echo Путь не указан.
  pause
  exit /b 1
)
if exist "%GAME%\ScrapMechanic.exe" (
  for %%I in ("%GAME%\") do set "GAME=%%~dpI"
)
if not exist "%GAME%\Release\ScrapMechanic.exe" (
  echo.
  echo [ОШИБКА] В папке "%GAME%" нет Release\ScrapMechanic.exe
  echo Нужна папка Scrap Mechanic, где лежит Release\ScrapMechanic.exe, а не папка Release.
  echo.
  pause
  exit /b 1
)
if not exist "%SRC_CBO%" (
  echo [ОШИБКА] В архиве нет Cache\Bundle\core_data.cbo. Распакуй архив полностью.
  pause
  exit /b 1
)

echo.
echo Устанавливаю файлы в: "%GAME%"
if not exist "%GAME%\Survival\Scripts\game" mkdir "%GAME%\Survival\Scripts\game"
if not exist "%GAME%\Cache\Bundle" mkdir "%GAME%\Cache\Bundle"
copy /Y "%SRC_LUA%" "%GAME%\Survival\Scripts\game\SurvivalGame.lua" >nul
if errorlevel 1 goto fail
copy /Y "%SRC_CBO%" "%GAME%\Cache\Bundle\core_data.cbo" >nul
if errorlevel 1 goto fail
echo.
echo Готово. Файлы заменены.
echo Проверка SHA256 для SurvivalGame.lua:
certutil -hashfile "%GAME%\Survival\Scripts\game\SurvivalGame.lua" SHA256
echo.
echo Теперь запусти Scrap Mechanic и заходи на сервер.
pause
exit /b 0

:fail
echo.
echo [ОШИБКА] Не удалось скопировать файлы. Возможно, нет прав или файл занят.
pause
exit /b 1
