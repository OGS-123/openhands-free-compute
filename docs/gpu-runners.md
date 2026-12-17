# Free/open-source runner software and GPU hardware

There is no general-purpose hosted GPU runner that this project can promise is both free and always available. This setup uses the open-source GitHub Actions self-hosted runner software on a GPU machine you control, plus CML for CI/ML workflow tooling. The software is free; the hardware, power, storage, and network are not necessarily free. A third-party provider may charge even if it advertises a limited free tier.

## Configure a runner

1. Use a Linux machine with an NVIDIA GPU and drivers, either hardware you control or a provider you have reviewed. In **Repository Settings → Actions → Runners**, add a self-hosted runner and follow GitHub's generated install/registration instructions. Keep it online when dispatching the workflow.
2. Apply the labels `self-hosted`, `linux`, `x64`, and `gpu`, or edit `.github/workflows/gpu-smoke-test.yml` to match. The workflow currently runs only on manual dispatch. Do not run untrusted pull-request code on a persistent runner with secrets, credentials, or access to sensitive networks.
3. Install a GPU-enabled llama.cpp build and place a permitted GGUF model on the runner. The workflow does not download weights or install drivers.
4. In repository **Settings → Secrets and variables → Actions → Variables**, add `LLAMA_MODEL_PATH` containing the absolute model path. Optionally add `LLAMA_SERVER_BIN` if `llama-server` is not on `PATH`, and `LLAMA_GPU_LAYERS` if you want to override the default of 99.
5. From **Actions → GPU runner smoke test → Run workflow**, start the check.

The job calls `nvidia-smi`, installs the CML CLI with `iterative/setup-cml`, starts llama.cpp bound to `127.0.0.1`, and checks its health and model-list endpoints. It exits after the smoke test and makes no service publicly reachable. GitHub-hosted free runners do not provide a GPU for this workflow; it requires your labeled self-hosted GPU runner.

## Persistent inference

The workflow is only a validation example, not a way to keep a GPU online or route OpenHands requests to an ephemeral runner. For the live local integration, run OpenHands Agent Canvas and llama.cpp together as described in [local setup](local-setup.md). For remote inference, use an always-on service or provider-supported arrangement, then connect OpenHands to it over a private, authenticated network. Review provider pricing, retention, networking, data-processing, and free-tier terms before sending code or prompts to a third party.

See the [CML project](https://github.com/iterative/cml) and its [documentation](https://cml.dev/doc) for supported CI workflows and runner options.
