# CML and third-party GPU runners

CML helps automate CI/ML workflows; it is not itself a free GPU provider. This example expects a GitHub Actions-compatible self-hosted runner with an NVIDIA GPU, a CUDA-enabled `llama-server` binary, and a GGUF model already present on disk. A cloud runner provider may charge for compute, storage, egress, or idle time even when it offers a limited free tier.

## Configure a runner

1. Provision/register a self-hosted GitHub Actions runner through your chosen provider. Apply the labels `self-hosted`, `linux`, `x64`, and `gpu`, or edit the workflow labels to match your runner. Use a disposable/isolated runner for untrusted pull-request code.
2. Install a GPU-enabled llama.cpp build and place a permitted GGUF model on the runner. The workflow does not download weights or install drivers.
3. In repository **Settings → Secrets and variables → Actions → Variables**, add `LLAMA_MODEL_PATH` containing the absolute model path. Optionally add `LLAMA_SERVER_BIN` if `llama-server` is not on `PATH`, and `LLAMA_GPU_LAYERS` if you want to override the default of 99.
4. From **Actions → GPU runner smoke test → Run workflow**, start the check.

The job calls `nvidia-smi`, installs the CML CLI with `iterative/setup-cml`, starts llama.cpp bound to `127.0.0.1`, and checks its health and model-list endpoints. It exits after the smoke test and makes no service publicly reachable.

## Persistent inference

The workflow is only a validation example, not a way to keep a GPU online or route OpenHands requests to an ephemeral runner. For a live OpenHands integration, use an always-on service or a provider-supported job/service arrangement, then connect OpenHands to it over a private, authenticated network. Review provider pricing, retention, networking, data-processing, and free-tier terms before sending code or prompts to a third party.

See the [CML project](https://github.com/iterative/cml) and its [documentation](https://cml.dev/doc) for supported CI workflows and runner options.
