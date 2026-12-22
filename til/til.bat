@echo off
rem usage: til.bat "aaj maine kya seekha"
cd /d "%~dp0"
if "%~1"=="" (
  echo Likho kya seekha: til.bat "aaj ka note"
  exit /b 1
)
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd"') do set TODAY=%%i
echo - %TODAY%: %~1>> NOTES.md
git add NOTES.md
git commit -m "TIL: %~1"
git push
