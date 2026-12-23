@echo off
REM run-tests.bat  -  runs every quiz and saves a report for each one.
REM Run it from inside the promptfoo-lab folder.
setlocal

REM Point promptfoo at Ollama on this computer
set OLLAMA_BASE_URL=http://127.0.0.1:11434

if not exist results mkdir results
set FAILED=0

echo.
echo === Quiz 1: first quiz ===
call promptfoo eval -c promptfooconfig.yaml --no-cache -o results\first-quiz.html
if errorlevel 1 set FAILED=1

echo.
echo === Quiz 2: key words and phrases ===
call promptfoo eval -c key-terms.yaml --no-cache -o results\key-terms.html
if errorlevel 1 set FAILED=1

echo.
echo === Quiz 3: custom checks ===
call promptfoo eval -c custom-checks.yaml --no-cache -o results\custom-checks.html
if errorlevel 1 set FAILED=1

echo.
echo === Quiz 4: truth sheet ===
call promptfoo eval -c truth-check.yaml --no-cache -o results\truth-check.html
if errorlevel 1 set FAILED=1

echo.
echo === Quiz 5: school office truth sheet ===
call promptfoo eval -c school-check.yaml --no-cache -o results\school-check.html
if errorlevel 1 set FAILED=1

echo.
if %FAILED%==1 (
  echo Some checks FAILED. Open the files in the results folder to see which ones.
  exit /b 1
)
echo Every check passed. Reports are in the results folder.
exit /b 0
