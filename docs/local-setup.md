# Local OpenHands + llama.cpp

This guide runs OpenHands Agent Canvas and llama.cpp on one host. The current OpenHands project uses the Agent Canvas application, which includes the OpenHands agent. The model endpoint stays on loopback.

## 1. Prepare a model server

Install Node.js 24+, `uv`, and a GPU-enabled or CPU-enabled `llama.cpp` build. Download a GGUF model that fits your hardware and whose license permits your use. Start the model server in one terminal, substituting the actual file path:

```sh
llama-server --model /path/to/model.gguf --host 127.0.0.1 --port 8080 --n-gpu-layers 99
```

`--n-gpu-layers 99` requests GPU offload; use a compatible GPU build and adjust for available VRAM. Omit or change it for CPU-only runs. Keep the listener on loopback. Do not bind it to a public interface without adding appropriate access controls.

Check that the server is ready and advertises a model:

```sh
curl -fsS http://127.0.0.1:8080/health
curl -fsS http://127.0.0.1:8080/v1/models
```

## 2. Start OpenHands Agent Canvas

> [!WARNING]
> Running the agent directly on your host can let it read and modify files, execute commands, and access the network as your user. Use a dedicated machine or isolated workspace and do not expose credentials or sensitive files. For more isolation, follow OpenHands' Docker sandbox setup and ensure the sandbox can reach the model server over a private route.

In a second terminal, start Agent Canvas:

```sh
npx @openhands/agent-canvas
```

Open the local URL printed at startup (normally `http://localhost:8000`). In **Settings → LLM**, create or edit an OpenAI-compatible profile:

- **Base URL:** `http://127.0.0.1:8080/v1`
- **Model:** use the model ID reported by `/v1/models`; use the provider prefix requested by your Agent Canvas version if it requires one.
- **API key:** llama.cpp does not enable API-key authentication by default. If the settings form requires a value, use a placeholder only for this private local endpoint.

OpenHands/Agent Canvas settings and labels can change between releases; see the [upstream LLM settings guide](https://docs.openhands.dev/openhands/usage/settings/llm-settings).

If you install Agent Canvas with Docker or run its agent backend in a separate container, `127.0.0.1` refers to that container, not the host. Configure a private route from the agent runtime to the model host and use that address as the base URL. Verify reachability from the agent runtime, not only from your browser.

## 3. Smoke test

Start a small, instruction-following model first, then submit a simple coding task in Agent Canvas using the OpenHands agent. If requests fail, verify the model ID, `/v1` URL, model context limits, available memory/VRAM, and network path. Model capability and quality vary; local inference is not guaranteed to match a hosted frontier model.

For upstream deployment and configuration details, see [OpenHands](https://github.com/OpenHands/OpenHands) and [llama.cpp](https://github.com/ggerganov/llama.cpp).
