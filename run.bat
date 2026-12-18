@echo off
if exist env.bat call env.bat
cd /d "%~dp0"

start "" build\release\PlatformDemo.exe
