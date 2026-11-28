@echo off
chcp 65001 > nul
setlocal enabledelayedexpansion

cd /d "%~dp0"
set "OUT_FILE=output.txt"
set "BAT_NAME=%~nx0"

if exist "%OUT_FILE%" del "%OUT_FILE%"

for /r %%F in (*) do (
    if /i not "%%~nxF"=="%OUT_FILE%" if /i not "%%~nxF"=="%BAT_NAME%" (
        set "REL_PATH=%%F"
        set "REL_PATH=!REL_PATH:%~dp0=!"
        echo ================================================== >> "%OUT_FILE%"
        echo FILE: !REL_PATH! >> "%OUT_FILE%"
        echo ================================================== >> "%OUT_FILE%"
        type "%%F" >> "%OUT_FILE%"
        echo. >> "%OUT_FILE%"
        echo. >> "%OUT_FILE%"
    )
)

echo 完了しました: %OUT_FILE%
pause