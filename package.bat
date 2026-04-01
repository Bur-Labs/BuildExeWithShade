@echo off
REM ── Valuer — build EXE ──────────────────────────────────────────────
REM Requirements:
REM   - JDK 17+ (jpackage)
REM   - Maven в PATH

setlocal

set APP_NAME=Valuer
set APP_VERSION=0.1
set MAIN_JAR=valuer-0.1.jar
set MAIN_CLASS=dev.burlabs.valuer.Launcher
set INPUT_DIR=target
set OUTPUT_DIR=dist

echo [1/3] Compiling and packaging fat JAR...
call mvn clean package -q
if errorlevel 1 (
    echo ERROR: Maven build failed.
    exit /b 1
)

echo [2/3] Creating EXE with jpackage...
if not exist %OUTPUT_DIR% mkdir %OUTPUT_DIR%

jpackage ^
  --type app-image ^
  --name "%APP_NAME%" ^
  --app-version "%APP_VERSION%" ^
  --vendor "dev.burlabs" ^
  --input "%INPUT_DIR%" ^
  --main-jar "%MAIN_JAR%" ^
  --main-class "%MAIN_CLASS%" ^
  --dest "%OUTPUT_DIR%" ^
  --java-options "--add-opens javafx.graphics/com.sun.javafx.application=ALL-UNNAMED"


if errorlevel 1 (
    echo ERROR: jpackage failed.
    exit /b 1
)

echo [3/3] Done!
echo Output: %OUTPUT_DIR%\%APP_NAME%\%APP_NAME%.exe
endlocal
