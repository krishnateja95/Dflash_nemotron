#!/usr/bin/env bash
set -euo pipefail


python "${SCRIPT_DIR}/2_script.py" \
  --limit 5000 \
  --concurrency 1024 \
  --max-tokens 8196 \
  --dataset magpie \
  --outfile "${SCRIPT_DIR}/magpie_regeneration_5000.jsonl"

python "${SCRIPT_DIR}/2_script.py" \
  --limit 5000 \
  --concurrency 2048 \
  --max-tokens 8196 \
  --dataset ultrachat \
  --outfile "${SCRIPT_DIR}/ultrachat_regeneration_5000.jsonl"
