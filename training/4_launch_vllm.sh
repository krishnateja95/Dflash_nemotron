#!/usr/bin/env bash
set -euo pipefail



python3 "${SCRIPT_DIR}/4_launch_vllm.py" nvidia/NVIDIA-Nemotron-3-Super-120B-A12B-BF16 \
  --hidden-states-path /tmp \
  --target-layer-ids 7 16 25 47 69 88 \
  -- \
  --max-model-len 8192 \
  --no-enable-chunked-prefill \
  --enforce-eager \
  -dp 1 \
  -tp 4 \
  --max_num_batched_tokens 8192 \
  --max_num_seqs 64 \
  --gpu-memory-utilization 0.92





