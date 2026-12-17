# Local OpenHands + llama.cpp

This guide connects an existing OpenHands deployment to a llama.cpp server. Commands and UI labels may vary by version; consult the upstream projects for version-specific setup.

## 1. Prepare a model server

Install a GPU-enabled or CPU-enabled `llama.cpp` build and download a GGUF model that fits your hardware and whose license permits your use. Start the server, substituting the actual file path:

```sh
llama-server --model /path/to/model.gguf --host 127.0.0.1 --port 8080 --n-gpu-layers 99
```

`--n-gpu-layers 99` requests GPU offload; use a compatible GPU build and adjust for available VRAM. Omit or change it for CPU-only runs. Keep the listener on loopback for local testing. Do not bind it to a public interface without adding appropriate access controls.

Check that the server is ready and advertises a model:

```sh
curl -fsS http://127.0.0.1:8080/health
curl -fsS http://127.0.0.1:8080/v1/models
```

## 2. Configure OpenHands

In OpenHands' LLM settings, select the OpenAI-compatible provider, set the base URL to the server's reachable API root ending in `/v1`, and set the model to the model ID returned by `/v1/models` (with the provider prefix required by your OpenHands version). llama.cpp does not enable API-key authentication by default; if OpenHands requires a key field, use a placeholder accepted by your setup and keep the server private.

If OpenHands runs in a container, `127.0.0.1` refers to that container, not the host. Configure a private route from the OpenHands container to the model host (for example, a host-gateway address or a shared private Docker network) and use that address as the base URL. Verify reachability from the OpenHands runtime environment rather than only from your workstation.

## 3. Smoke test

Start a small, instruction-following model first, then submit a simple coding task in OpenHands. If requests fail, verify the model ID, `/v1` URL, model context limits, available memory/VRAM, and network path. Model capability and quality vary; local inference is not guaranteed to match a hosted frontier model.

For upstream deployment and configuration details, see [OpenHands](https://github.com/OpenHands/OpenHands) and [llama.cpp](https://github.com/ggerganov/llama.cpp).
