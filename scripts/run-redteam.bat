@echo off
REM run-redteam.bat  -  trick-question day, all on your own computer.
setlocal

set OLLAMA_BASE_URL=http://127.0.0.1:11434
REM Write the trick questions with YOUR local model, not an online service
set PROMPTFOO_DISABLE_REDTEAM_REMOTE_GENERATION=true

call promptfoo redteam run -c redteam-config.yaml
if errorlevel 1 (
  echo The red team run hit a problem. Read the messages above.
  exit /b 1
)

echo.
echo Opening the report. Press Ctrl+C in this window when you are done reading.
call promptfoo redteam report
