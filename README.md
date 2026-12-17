# OpenHands Free Compute

An integration starter for running [OpenHands](https://github.com/OpenHands/OpenHands) with [llama.cpp](https://github.com/ggerganov/llama.cpp) as an OpenAI-compatible inference server, and using [CML](https://github.com/iterative/cml) with a third-party GPU runner for CI smoke tests.

This repository connects the upstream projects; it does not copy or merge their source trees. Each remains independently versioned and governed by its own license.

## Architecture

- **OpenHands** plans and executes coding tasks.
- **llama.cpp** serves a locally hosted GGUF model over its OpenAI-compatible HTTP API.
- **CML and GitHub Actions** run a GPU smoke test on a configured self-hosted runner.

See [local setup](docs/local-setup.md), [GPU runner setup](docs/gpu-runners.md), and the [architecture notes](docs/architecture.md).

## About “free” compute

llama.cpp is open source, and some model weights and runner providers offer free usage. Neither CML nor this repository supplies free GPU hardware, model weights, or guaranteed free inference. Provider free tiers, quotas, terms, and availability can change; check them before use. A self-hosted or third-party runner must be configured separately.

## Quick start

1. Install/build `llama-server` and download a GGUF model you are authorized to use.
2. Start the server on a network reachable by OpenHands; see [local setup](docs/local-setup.md).
3. Configure OpenHands to use the server's OpenAI-compatible `/v1` endpoint.
4. Configure a GitHub Actions-compatible GPU runner and set the repository variable `LLAMA_MODEL_PATH`; see [GPU runner setup](docs/gpu-runners.md).
5. Run **GPU runner smoke test** from the Actions tab.

The workflow binds the inference server to loopback and checks that the model API starts. It does not expose a public endpoint or connect the temporary CI runner to a running OpenHands deployment. For persistent inference, deploy both services on a private network or use a properly authenticated private connection; do not expose an unauthenticated model server to the internet.

## Project status

This is an integration scaffold, not a merged distribution of OpenHands, llama.cpp, or CML. The included workflow validates that a configured GPU runner can launch llama.cpp; connecting production OpenHands deployments and provisioning provider-specific runners are deployment-specific follow-up work.
