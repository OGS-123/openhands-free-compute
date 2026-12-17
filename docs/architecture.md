# Architecture and boundaries

This repository composes upstream services instead of copying their code.

```text
Browser -> OpenHands Agent Canvas -> OpenAI-compatible API -> llama.cpp / GGUF model
    |                                                      |
    +-> GitHub Pages static connection helper              +-> same host/private network

Separately: GitHub Actions + CML -> self-hosted GPU runner -> llama.cpp smoke test
```

## Components

- **OpenHands Agent Canvas** is the current self-hosted OpenHands UI and agent orchestration application. Install/run it on the machine that can reach the model endpoint.
- **llama.cpp** loads a GGUF model and exposes the OpenAI-compatible API used by OpenHands.
- **CML** is an open-source CI/ML workflow tool. The example uses its GitHub setup action inside Actions. A GPU machine must already be registered as a self-hosted GitHub Actions runner.
- **GitHub Pages** can publish the static helper in `site/`. It stores endpoint URLs in browser local storage and optionally checks llama.cpp from the user's browser; it is not an inference service or proxy.

## Network and lifecycle

For local use, OpenHands Agent Canvas and llama.cpp run on the same host, so the model endpoint can remain on loopback. If OpenHands runs in a container or on a different host, configure a private route and set the endpoint to an address reachable from the agent runtime (not merely from the user's browser).

The included Actions job is an isolated smoke test. It starts llama.cpp on loopback, checks readiness, then shuts it down. It does not create a durable inference service or connect the temporary runner to OpenHands. Do not expose the default unauthenticated llama.cpp endpoint publicly.

## Licensing

No upstream source is vendored here. OpenHands, llama.cpp, CML, and any selected model remain subject to their own licenses and terms. Review model-specific usage terms before downloading or deploying weights.
