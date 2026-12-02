#!/usr/bin/env bash
# Runs the backend tests of all three services and saves the full output to docs/test-output.txt
# Usage (from the project root):  bash scripts/run-tests.sh
cd "$(dirname "$0")/.." || exit 1
OUT=docs/test-output.txt
: > "$OUT"
for s in auth-service workshop-service registration-service; do
  echo "===== $s =====" | tee -a "$OUT"
  (cd "$s" && mvn test 2>&1) | tee -a "$OUT" | grep -E "Tests run:|BUILD|ERROR" 
  echo | tee -a "$OUT"
done
echo "Full output saved to $OUT"
