#!/usr/bin/env bash
set -euo pipefail

: "${LLAMA_MODEL_PATH:?Set the LLAMA_MODEL_PATH Actions variable to a GGUF model on the runner}"
if [[ ! -r "$LLAMA_MODEL_PATH" ]]; then
  printf 'Model is not readable: %s\n' "$LLAMA_MODEL_PATH" >&2
  exit 1
fi

server_bin=${LLAMA_SERVER_BIN:-llama-server}
gpu_layers=${LLAMA_GPU_LAYERS:-99}
log_file=$(mktemp)
"$server_bin" --model "$LLAMA_MODEL_PATH" --host 127.0.0.1 --port 8080 --n-gpu-layers "$gpu_layers" >"$log_file" 2>&1 &
server_pid=$!
cleanup() {
  kill "$server_pid" 2>/dev/null || true
  wait "$server_pid" 2>/dev/null || true
  rm -f "$log_file"
}
trap cleanup EXIT

ready=false
for _ in $(seq 1 120); do
  if curl --fail --silent http://127.0.0.1:8080/health >/dev/null; then
    if ! kill -0 "$server_pid" 2>/dev/null; then
      printf 'llama-server exited while its health endpoint responded; log follows:\n' >&2
      cat "$log_file" >&2
      exit 1
    fi
    ready=true
    break
  fi
  if ! kill -0 "$server_pid" 2>/dev/null; then
    printf 'llama-server exited before becoming healthy; log follows:\n' >&2
    cat "$log_file" >&2
    exit 1
  fi
  sleep 5
done

if [[ "$ready" != true ]]; then
  printf 'llama-server did not become healthy in 10 minutes; log follows:\n' >&2
  cat "$log_file" >&2
  exit 1
fi

curl --fail --silent --show-error http://127.0.0.1:8080/v1/models
