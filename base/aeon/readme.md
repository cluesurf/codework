# Aeon

Express value invariants directly in Liquid Types verified by SMT solvers and synthesize missing ?hole implementations via genetic programming, enumerative search, or LLMs. Makes refinement predicates ({x:Int | x > 0}), termination metrics (decreasing_by), and synthesis holes (?hole) first-class language constructs backed by Z3, cvc5, and Python FFI.

## Implementation notes

- Upstream public repository: [alcides/aeon](https://github.com/alcides/aeon).
- Aeon is developed at LASIGE, University of Lisbon, combining Liquid Types verified via Z3 and cvc5 with `?hole` program synthesis.
- It distributes on PyPI (`aeonlang`), bridges natively to Python functions, and exports standalone pure-Python code.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Native refinement predicates and synthesis holes allow mixing formal verification with search-driven code generation.
- Python-hosted execution and SMT solver latency target verification and synthesis workloads rather than low-level runtime speed.
