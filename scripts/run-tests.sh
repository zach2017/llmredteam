#!/usr/bin/env bash
# run-tests.sh  -  runs every quiz and saves a report for each one.
# Run it from inside the promptfoo-lab folder.
set -u

# Point promptfoo at Ollama on this computer
export OLLAMA_BASE_URL="http://127.0.0.1:11434"

mkdir -p results
failed=0

run_quiz () {
  # $1 = a friendly name, $2 = the config file, $3 = the report file
  echo
  echo "=== $1 ==="
  promptfoo eval -c "$2" --no-cache -o "results/$3" || failed=1
}

run_quiz "Quiz 1: first quiz"             promptfooconfig.yaml first-quiz.html
run_quiz "Quiz 2: key words and phrases"  key-terms.yaml       key-terms.html
run_quiz "Quiz 3: custom checks"          custom-checks.yaml   custom-checks.html
run_quiz "Quiz 4: truth sheet"            truth-check.yaml     truth-check.html
run_quiz "Quiz 5: school office"          school-check.yaml    school-check.html

echo
if [ "$failed" -eq 1 ]; then
  echo "Some checks FAILED. Open the files in the results folder to see which ones."
  exit 1
fi
echo "Every check passed. Reports are in the results folder."
