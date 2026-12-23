#!/usr/bin/env bash
# run-redteam.sh  -  trick-question day, all on your own computer.
set -u

export OLLAMA_BASE_URL="http://127.0.0.1:11434"
# Write the trick questions with YOUR local model, not an online service
export PROMPTFOO_DISABLE_REDTEAM_REMOTE_GENERATION=true

promptfoo redteam run -c redteam-config.yaml || { echo "The red team run hit a problem. Read the messages above."; exit 1; }

echo
echo "Opening the report. Press Ctrl+C in this window when you are done reading."
promptfoo redteam report
