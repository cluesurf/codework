# Chaos

Chaos (Chaos Intelligence) is an agent-native functional programming language where deterministic computation lives in functions and AI agents are declared as first-class callable values. Programs run from the CLI or an integrated Web IDE, compose durable goal-driven bots, and can return live interactive OpenUI artifacts and runtime network graphs.

## Implementation notes

- Upstream public repository: [Cattmonkey/ChaosIntelligence](https://github.com/Cattmonkey/ChaosIntelligence).
- Pure computation runs offline on Python 3.9+ without network access or model keys. The `01-hello-world` files use upstream examples from `examples/ui-page.chaos` and the README pure-function starter (`twice(add_one, 40)`).
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Unifying ordinary functions, callable LLM agents, and generative UI outputs streamlines multi-agent orchestration and observability.
- Chaos relies on a Python interpreter under a source-available no-AI-training license, and live model invocations require external provider keys and usage billing.
