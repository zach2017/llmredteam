@echo off
REM setup.bat  -  gets a Windows computer ready. Run it one time.
setlocal

echo.
echo === Step 1 of 5: Looking for Node.js ===
where node >nul 2>nul
if errorlevel 1 goto NO_NODE
node --version
node -e "const v=process.versions.node.split('.').map(Number);process.exit(v[0]>22||(v[0]===22&&v[1]>=22)?0:1)"
if errorlevel 1 goto OLD_NODE

echo.
echo === Step 2 of 5: Looking for Ollama ===
where ollama >nul 2>nul
if errorlevel 1 goto NO_OLLAMA
ollama --version

echo.
echo === Step 3 of 5: Waking up Ollama ===
curl -s -o nul http://127.0.0.1:11434/api/tags
if errorlevel 1 (
  echo Ollama is asleep. Starting it in a small window...
  start "Ollama" /min ollama serve
  timeout /t 5 /nobreak >nul
)

echo.
echo === Step 4 of 5: Downloading the llama3.2 model. It is about 2 GB. ===
ollama pull llama3.2
if errorlevel 1 goto PULL_FAILED

echo.
echo === Step 5 of 5: Installing promptfoo ===
REM "call" means: go run that program, then COME BACK to this script.
call npm install -g promptfoo
if errorlevel 1 goto NPM_FAILED
call promptfoo --version

echo.
echo All set! Next, run run-tests.bat
exit /b 0

:NO_NODE
echo Node.js is not installed. Get the LTS version from https://nodejs.org
echo Then close this window, open a new one, and run setup.bat again.
exit /b 1

:OLD_NODE
echo Your Node.js is too old. promptfoo needs version 22.22.0 or newer.
echo Get the LTS version from https://nodejs.org and run setup.bat again.
exit /b 1

:NO_OLLAMA
echo Ollama is not installed. Get it from https://ollama.com/download
echo Then close this window, open a new one, and run setup.bat again.
exit /b 1

:PULL_FAILED
echo The model download did not finish. Check your internet and try again.
exit /b 1

:NPM_FAILED
echo promptfoo did not install. Read the red text above for the reason.
exit /b 1
