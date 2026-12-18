@echo off
if exist env.bat call env.bat
cd /d "%~dp0"

cmake --build build\release
if errorlevel 1 goto :error

mkdir dist\windows 2>nul
copy /y build\release\PlatformDemo.exe dist\windows\
if errorlevel 1 goto :error

windeployqt --release --compiler-runtime --dir dist\windows dist\windows\PlatformDemo.exe
if errorlevel 1 goto :error

echo.
echo Готово. Запускай двойным щелчком: dist\windows\PlatformDemo.exe
pause
exit /b 0

:error
echo.
echo Сборка или развёртывание завершились с ошибкой.
pause
exit /b 1
