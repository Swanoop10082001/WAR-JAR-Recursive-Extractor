@echo off
setlocal enabledelayedexpansion

REM ============ CONFIG ============
set "SRC=%~1"
if "%SRC%"=="" set "SRC=%CD%"
set "OUT=%~2"
if "%OUT%"=="" set "OUT=%CD%\_merged"

REM 1 = keep .war/.jar files after extracting them
REM 0 = delete them (pure exploded tree)
set "KEEP_ARCHIVES=1"

echo Source : "%SRC%"
echo Output : "%OUT%"
echo.

REM ---- sanity checks ----
where tar >nul 2>&1
if errorlevel 1 (
    echo [ERROR] 'tar' not found. Windows 10 1803+ / 11 required.
    exit /b 1
)
if not exist "%SRC%" (
    echo [ERROR] Source folder does not exist: "%SRC%"
    exit /b 1
)
if not exist "%OUT%" mkdir "%OUT%"

set "DONE=%TEMP%\warjar_done_%RANDOM%%RANDOM%.txt"
type nul > "%DONE%"
set /a TOTAL=0

REM ============ PHASE 1: extract archives directly in source ============
echo === Phase 1: extract .war / .jar found in source ===
for /r "%SRC%" %%F in (*.war *.jar) do (
    findstr /x /c:"%%F" "%DONE%" >nul 2>&1
    if errorlevel 1 (
        echo   [EXTRACT] %%F
        tar -xf "%%F" -C "%OUT%"
        >>"%DONE%" echo %%F
        if "!KEEP_ARCHIVES!"=="0" del /q "%%F"
        set /a TOTAL+=1
    )
)
echo.

REM ============ PHASE 2+: recursive nested extraction ============
set /a PASS=0

:extractloop
set "NEW=0"
set /a PASS+=1
echo === Phase 2 pass !PASS!: scanning output for nested .war / .jar ===
for /r "%OUT%" %%F in (*.war *.jar) do (
    findstr /x /c:"%%F" "%DONE%" >nul 2>&1
    if errorlevel 1 (
        echo   [NESTED] %%F
        tar -xf "%%F" -C "%OUT%"
        >>"%DONE%" echo %%F
        if "!KEEP_ARCHIVES!"=="0" del /q "%%F"
        set "NEW=1"
        set /a TOTAL+=1
    )
)
if "!NEW!"=="1" goto extractloop

del "%DONE%" 2>nul

echo.
echo ============================================
echo  DONE. Extracted !TOTAL! archive(s).
echo  Merged project : "%OUT%"
echo ============================================
endlocal