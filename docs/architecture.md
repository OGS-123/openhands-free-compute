# Architecture and boundaries

This repository composes upstream services instead of copying their code.

```text
User -> OpenHands agent -> OpenAI-compatible API -> llama.cpp / GGUF model
                                            |
                      separately: GitHub Actions + CML -> configured GPU runner
```

## Components

- **OpenHands** remains the coding-agent UI and orchestration layer. Point its LLM provider at a reachable llama.cpp server endpoint.
- **llama.cpp** loads a GGUF model and exposes the OpenAI-compatible API used by OpenHands.
- **CML** is an open-source CI/ML workflow tool. The example uses its GitHub setup action inside Actions; a GPU-capable runner must already be registered/configured with the repository or provisioned through a provider workflow.

## Network and lifecycle

The included Actions job is an isolated smoke test. It starts llama.cpp on loopback, checks readiness, then shuts it down. It does not expose the model endpoint, create a durable inference service, or connect to a separately deployed OpenHands instance. For actual use, OpenHands and the model server need network reachability. Prefer a private network and authentication/transport controls appropriate to the deployment; do not expose the default unauthenticated llama.cpp endpoint publicly.

## Licensing

No upstream source is vendored here. OpenHands, llama.cpp, CML, and any selected model remain subject to their own licenses and terms. Review model-specific usage terms before downloading or deploying weights.
