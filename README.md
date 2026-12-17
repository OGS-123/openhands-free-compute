# OpenHands Free Compute

A runnable integration of [OpenHands Agent Canvas](https://github.com/OpenHands/OpenHands), [llama.cpp](https://github.com/ggerganov/llama.cpp), and a self-hosted GitHub Actions GPU runner. Includes a standalone HTML control page for [GitHub Pages](https://pages.github.com/).

The upstream source trees remain separate. This project connects their published interfaces and workflows; it does not copy or relicense upstream code.

## What runs where

- **Agent Canvas** provides the OpenHands UI and coding agent on your computer or server.
- **llama.cpp** serves a GGUF model on the same host over its OpenAI-compatible API.
- **GitHub Actions + CML** run an optional GPU smoke test on a self-hosted GPU runner you control.
- **GitHub Pages** hosts `site/index.html`, a standalone connection helper. It stores endpoint URLs in that browser only; it does not host the model or proxy requests.

## Quick start

1. Install Node.js 24+, `uv`, and a llama.cpp build appropriate for your GPU. Download a GGUF model whose license permits your use.
2. Start the model server and OpenHands as described in [local setup](docs/local-setup.md).
3. Configure the OpenHands LLM profile to use the llama.cpp `/v1` endpoint and the model ID returned by `/v1/models`.
4. To run CI smoke tests, configure your own GPU machine as a self-hosted GitHub Actions runner and follow [GPU runner setup](docs/gpu-runners.md).
5. In **Settings → Pages**, choose **GitHub Actions** as the deployment source. The Pages workflow publishes `site/`; open the Pages URL when deployment completes.

## Compute is not guaranteed free

OpenHands, llama.cpp, CML, and the GitHub Actions runner software are open source. They do not provide free GPU hardware. Using your own GPU host can avoid a hosted-GPU bill, but you still pay for hardware, electricity, storage, and network access. Third-party GPU free tiers and quotas can change and are not promised by this project.

## Security

Keep llama.cpp and the OpenHands backend on loopback or a private network. Do not expose an unauthenticated model API or agent service to the public internet. OpenHands agents can execute code and access files available to their runtime. Use an isolated workspace or Docker sandbox, and review OpenHands' self-hosting security guidance before any remote deployment. The GitHub Pages page is static and never asks for or stores API keys.

See [architecture](docs/architecture.md), [local setup](docs/local-setup.md), and [GPU runner setup](docs/gpu-runners.md).
