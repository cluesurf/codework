# Dawn

Dawn is a self-hosted functional programming language built around immutable data, algebraic data types with exhaustive pattern matching, and explicit effect rows written into function signatures. It ships peer JVM bytecode and native C backends verified for matching results plus a cuTile backend that lowers named-effect kernels to CUDA Tile IR.

## Implementation notes

- Upstream public repository: [dawnop/dawn-lang](https://github.com/dawnop/dawn-lang).
- Releases publish a native Linux x86-64 executable (`dawnc-linux-x86_64`) and a self-hosted JVM JAR (`dawn-selfhost.jar`) for JDK 21+.
- The `01-hello-world` files use the upstream `site/pages/hello.dawn` entry program and await live toolchain verification in `cluesurf/codework`.

## Trade-offs

- Explicit effect signatures (`!io`) and release API diff reports surface any capability expansion before upgrading dependencies.
- Prebuilt native compiler executables currently target Linux x86-64 only, and native `run`, `build`, and `test` require a host C compiler.
