@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist config.ini (
    copy /y config.example.ini config.ini >nul
    echo 已创建 config.ini，请填写欧路 API 密钥后重新运行。
    pause
    exit /b 1
)
where py >nul 2>nul
if %errorlevel%==0 (
    py -3 sync_words.py
) else (
    python sync_words.py
)
echo.
pause
