@echo off
chcp 65001 >nul
cd /d "%~dp0"

if not exist out mkdir out
javac -encoding UTF-8 -d out src\*.java
if errorlevel 1 (
    echo.
    echo Erro ao compilar o projeto.
    pause
    exit /b 1
)

java -Dfile.encoding=UTF-8 -Dstdout.encoding=UTF-8 -cp out Main
echo.
pause
