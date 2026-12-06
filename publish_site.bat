@echo off
cd /d %~dp0

echo ==============================
echo NOVARY PICKS PUBLISH
echo ==============================

copy /Y reports\site\index.html publish\novary-picks\index.html >nul

cd publish\novary-picks

git add index.html

git diff --cached --quiet

if %errorlevel%==0 (
    echo.
    echo NO CHANGES
    echo GitHub is already up to date.
    pause
    exit /b 0
)

git commit -m "Update NOVARY PICKS"
git push origin main

echo.
echo ==============================
echo PUBLISH DONE
echo ==============================
echo https://kycompany0801.github.io/novary-picks/

pause