# Zed

Zed (ZedPL) is a reactive dataflow programming language built on category theory by Luke Hutchison (`https://zedlang.org/`, `https://github.com/ZedPL/zedc`).

## Core characteristics

- **Acyclic value-dependency DAG:** Removes reading the current value of mutable places, enabling automatic multicore and GPU parallelization, zero data races, and bit-identical deterministic reductions.
- **Memory model:** Exact pause-free reference counting with Perceus-style in-place reuse (`RC == 1`).
- **Types and verification:** Set-theoretic unions, intersections, complements, explicit failure atoms (`T | #atom`), bounded refinement domains (`int[0..=15]`), units of measure, forward/reverse automatic differentiation, and polynomial-time abstract-domain checking backed by Lean 4 certificate soundness proofs.
- **Targets and tooling:** Self-hosted compiler (`zedc`) emitting native CPU binaries, WebAssembly (`wasm32-wasi`), CUDA/SPIR-V GPU kernels, and C libraries, paired with `zedc fmt`, `zedc lsp`, `zedc test`, `zedc doc`, `zedc proof`, and `zedc repl`.
