#!/usr/bin/env bash
# Muse Glimmer 1.5 30B — llama.cpp 启动脚本（INT4 QAT GGUF + DFlash-2）
# 环境变量可覆盖：MODEL, MMProj, DRAFT, CTX, PORT, NGL, EXTRA
# 需要 llama.cpp b10355+（muse-glimmer 架构）+ PR #35153/#35154（视频/混合 SWA KV）
set -euo pipefail

MODEL="${MODEL:-Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf}"
MMPROJ="${MMPROJ:-mmproj-Muse-Glimmer-1.5-30B-INT4.gguf}"
DRAFT="${DRAFT:-dflash-Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf}"
CTX="${CTX:-131072}"          # 24GB 官方档 512K；1M 需 vision CPU 卸载
PORT="${PORT:-8080}"
NGL="${NGL:-99}"
EXTRA="${EXTRA:-}"

LLAMA_SERVER="${LLAMA_SERVER:-./llama.cpp/build/bin/llama-server}"

echo "Muse Glimmer 1.5 30B · ctx=$CTX · port=$PORT"
exec "$LLAMA_SERVER" \
  -m "$MODEL" \
  --mmproj "$MMPROJ" --image-max-tokens 4096 \
  --model-draft "$DRAFT" \
  --spec-type draft-dflash --spec-draft-n-max 15 -ngld 999 \
  -ngl "$NGL" -fa on -c "$CTX" \
  --temp 1.0 --top-p 0.95 --top-k 64 \
  --host 0.0.0.0 --port "$PORT" \
  $EXTRA

# 1M 上下文 + 4-bit 全局 KV（多卡/大内存）：
#   EXTRA="-ctk q4_1 -ctv q4_1 --cache-type-k-swa f16 --cache-type-v-swa f16 --split-mode layer" CTX=1048576 ./run-24gb.sh
# CUDA 编译需把 q4_1-q4_1 加进 -DGGML_CUDA_FA_QUANTS
