# Vx

Vx is a heterogeneous systems programming language that encodes hardware topology, memory spaces, and address reachability directly in the type system. Built on Rust, LLVM 22, MLIR, and Z3, it checks device pointer visibility, memory capacity limits, and cross-bus transfers before execution across CPUs, GPUs, NPUs, and the Apple Neural Engine.

## Implementation notes

- Upstream public repository: [vx-lang/Vx](https://github.com/vx-lang/Vx).
- The `vxc` compiler executes programs via its built-in JIT by default or emits native binaries with `--action emit-exe`. The `01-hello-world` files use the upstream README `matmul.vx` demo and `examples/docker_smoke.vx`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Static memory-space provenance and Z3-verified transfer contracts prevent cross-device pointer errors and out-of-memory surprises at compile time.
- Building and running native heterogeneous programs requires LLVM 22, Z3, and declarative hardware fleet specifications in an early v0.0.7 prototype.
