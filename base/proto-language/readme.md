# Proto Language

Proto Language is an open-source MIT Python-embedded domain-specific language from Evo Design for generative biology. Developers express DNA, RNA, and protein design goals as declarative `Segment`, `Construct`, `Generator`, `Constraint`, and `Optimizer` pipelines that run a propose-score-refine optimization loop backed by `proto-tools`.

## Implementation notes

- Upstream public repository: [evo-design/proto-language](https://github.com/evo-design/proto-language).
- Requires Python 3.12+ and `pip install proto-language`, with isolated tool environments managed under `PROTO_HOME` and optional remote GPU execution on Modal. The `01-hello-world` files use the minimal DNA optimization example `examples/scripts/toy.py`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Declarative constraint wiring separates biological sequence goals from isolated structure-prediction and protein-language-model tool runtimes.
- Full generative workflows depend on Python 3.12+, large model weight caches or remote Modal GPUs, and gated HuggingFace credentials for models such as ESM3 and AlphaGenome.
