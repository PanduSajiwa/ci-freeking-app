@echo off
REM ============================================================
REM  kp_system_parking backup dumper (Windows)
REM ------------------------------------------------------------
REM  Writes a portable, timestamped .sql dump into .\backup\
REM  Usage:
REM     backup\dump.bat                 (prompts for MySQL password)
REM     backup\dump.bat <password>      (password as first arg; quote if special chars)
REM
REM  Requires: mysqldump on PATH. If MySQL is installed under
REM  "C:\Program Files\MySQL\MySQL Server X.Y\bin" and not on PATH,
REM  edit MYSQLDUMP= below to the full path.
REM ============================================================

setlocal ENABLEEXTENSIONS ENABLEDELAYEDEXPANSION

REM --- Config ----------------------------------------------------
set "DB=kp_system_parking"
set "USER=root"
set "MYSQLDUMP=mysqldump"
REM If mysqldump is not on PATH, uncomment and set:
REM set "MYSQLDUMP=C:\Program Files\MySQL\MySQL Server 8.4\bin\mysqldump.exe"

REM Output dir = folder this script lives in
set "OUTDIR=%~dp0"
if "%OUTDIR:~-1%"=="\" set "OUTDIR=%OUTDIR:~0,-1%"

REM --- Timestamp: YYYYMMDD_HHMM (locale-independent) ------------
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmm"') do set "TS=%%i"
set "OUTFILE=%OUTDIR%\kp_system_parking_%TS%.sql"

REM --- Password: arg or prompt ----------------------------------
set "PASS=%~1"
if "%PASS%"=="" (
    set /p "PASS=MySQL password for %USER%: "
)

echo.
echo === Dumping %DB% to:
echo     %OUTFILE%
echo.

"%MYSQLDUMP%" -u %USER% -p%PASS% ^
    --databases %DB% ^
    --add-drop-database ^
    --add-drop-table ^
    --single-transaction ^
    --default-character-set=utf8mb4 ^
    --set-gtid-purged=OFF ^
    --column-statistics=0 ^
    --no-tablespaces ^
    --routines --triggers --events ^
    > "%OUTFILE%"

if errorlevel 1 (
    echo.
    echo [FAIL] mysqldump returned an error. Dump file may be incomplete.
    if exist "%OUTFILE%" del "%OUTFILE%"
    endlocal
    exit /b 1
)

for %%A in ("%OUTFILE%") do set "SIZE=%%~zA"
echo [OK]  Dump complete. Size: %SIZE% bytes.
echo.
echo To restore on another machine:
echo     mysql -u root -p ^< "%OUTFILE%"
echo.

endlocal
exit /b 0
