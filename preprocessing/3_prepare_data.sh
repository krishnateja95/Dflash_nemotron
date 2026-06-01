#!/usr/bin/env bash
set -euo pipefail

python "${SCRIPT_DIR}/3_prepare_data.py" \
  --model nvidia/NVIDIA-Nemotron-3-Super-120B-A12B-BF16 \
  --data "${SCRIPT_DIR}/../data_generation/ultrachat_regeneration.jsonl" "${SCRIPT_DIR}/../data_generation/magpie_regeneration.jsonl" \
  --output "${SCRIPT_DIR}/../../prepared_data" \
  --seq-length 8191
