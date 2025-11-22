#!/bin/bash

GPUS="0,1"
MODEL="meta-llama/Meta-Llama-3-8B"

echo "=== start ==="

echo "[1/7] LLM.int8..."
bash scripts/run_llmint8.sh $GPUS $MODEL

echo "[2/7] SmoothQuant..."
bash scripts/run_smoothquant.sh $GPUS $MODEL

echo "[3/7] GPTQ..."
bash scripts/run_gptq.sh $GPUS $MODEL

echo "[4/7] KVQuant..."
bash scripts/run_kvquant.sh $GPUS $MODEL

echo "[5/7] LUTGEMM..."
bash scripts/run_lutgemm.sh $GPUS $MODEL 0

echo "[6/7] SPQR..."
bash scripts/run_spqr.sh $GPUS $MODEL

echo "[7/7] ZeroQuant..."
bash scripts/run_zeroquant.sh $GPUS $MODEL

echo "=== finished ==="