#!/usr/bin/env bash
set -euo pipefail

export TRACKIO_DIR="${TRACKIO_DIR:-${SCRIPT_DIR}/../../Nemotron}"
mkdir -p "$TRACKIO_DIR"

torchrun \
  --standalone \
  --nproc_per_node=2 "${SCRIPT_DIR}/5_train.py" \
  --verifier-name-or-path nvidia/NVIDIA-Nemotron-3-Super-120B-A12B-BF16 \
  --draft-hidden-act silu \
  --data-path "${SCRIPT_DIR}/../../prepared_data_sample" \
  --on-missing generate \
  --on-generate delete \
  --scheduler-type cosine \
  --draft-vocab-size 32000 \
  --max-anchors 3072 \
  --target-layer-ids 7 16 25 47 69 \
  --speculator-type dflash \
  --num-layers 5 \
  --logger trackio \
  --run-name demo_qwen3_9b \
  --lr 0.0006 \
  --epochs 1 \
  --num-workers 16
