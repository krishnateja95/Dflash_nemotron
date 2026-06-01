#!/usr/bin/env bash
set -euo pipefail

python "${SCRIPT_DIR}/3_prepare_data.py" \
  --max-samples 5000 \
  --model nvidia/NVIDIA-Nemotron-3-Super-120B-A12B-BF16 \
  --data "${SCRIPT_DIR}/../data_generation/ultrachat_regeneration_5000.jsonl" "${SCRIPT_DIR}/../data_generation/magpie_regeneration_5000.jsonl" \
  --output "${SCRIPT_DIR}/../../prepared_data_sample" \
  --assistant-pattern "<\|im_start\|>assistant\s*([\s\S]*?)<\|im_end\|>"
