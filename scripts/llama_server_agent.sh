#!/usr/bin/env bash

kitty --hold llama-server \
    --model "$HOME/Models/AI/Qwen4-35B-A3B-UD-Q4_K_XL-00001-of-00002.gguf" \
    --ctx-size 1048576 \
    --cache-type-k q8_0 \
    --cache-type-v q8_0 \
    --temperature 1.0 \
    --top-p 0.95 \
    --top-k 20 \
    --min-p 0.0 \
    --presence-penalty 0.0 \
    --repeat-penalty 1.0 \
    --spec-type draft-mtp \
    --spec-draft-n-max 2 \
    --reasoning on \
    --reasoning-effort xhigh \
    --host localhost \
    --port 9931 \
    --cors-origins localhost \
    --agent
