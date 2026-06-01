#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENV_PATH="${VENV_PATH:-$HOME/virtual_envs/Dflash/bin/activate}"
if [[ -f "${VENV_PATH}" ]]; then
  # shellcheck source=/dev/null
  source "${VENV_PATH}"
fi

python "${SCRIPT_DIR}/3_prepare_data.py" \
  --model nvidia/NVIDIA-Nemotron-3-Super-120B-A12B-BF16 \
  --data "${SCRIPT_DIR}/../data_generation/ultrachat_regeneration.jsonl" "${SCRIPT_DIR}/../data_generation/magpie_regeneration.jsonl" \
  --output "${SCRIPT_DIR}/../../prepared_data_final" \
  --assistant-pattern "<\|im_start\|>assistant\s*([\s\S]*?)<\|im_end\|>"
