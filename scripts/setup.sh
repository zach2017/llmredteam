#!/usr/bin/env bash
# setup.sh  -  gets a Mac or Linux computer ready. Run it one time.
set -u

echo
echo "=== Step 1 of 5: Looking for Node.js ==="
if ! command -v node >/dev/null 2>&1; then
  echo "Node.js is not installed."
  echo "Mac: run 'brew install node' or get the LTS version from https://nodejs.org"
  exit 1
fi
node --version
if ! node -e "const v=process.versions.node.split('.').map(Number);process.exit(v[0]>22||(v[0]===22&&v[1]>=22)?0:1)"; then
  echo "Your Node.js is too old. promptfoo needs version 22.22.0 or newer."
  exit 1
fi

echo
echo "=== Step 2 of 5: Looking for Ollama ==="
if ! command -v ollama >/dev/null 2>&1; then
  echo "Ollama is not installed. Get it from https://ollama.com/download"
  exit 1
fi
ollama --version

echo
echo "=== Step 3 of 5: Waking up Ollama ==="
if ! curl -s -o /dev/null http://127.0.0.1:11434/api/tags; then
  echo "Ollama is asleep. Starting it in the background..."
  ollama serve >/dev/null 2>&1 &
  sleep 5
fi

echo
echo "=== Step 4 of 5: Downloading the llama3.2 model. It is about 2 GB. ==="
ollama pull llama3.2 || { echo "The model download did not finish. Check your internet and try again."; exit 1; }

echo
echo "=== Step 5 of 5: Installing promptfoo ==="
npm install -g promptfoo || { echo "promptfoo did not install. Read the messages above for the reason."; exit 1; }
promptfoo --version

echo
echo "All set! Next, run ./scripts/run-tests.sh"
