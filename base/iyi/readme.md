# iyi

iyi is a compiled general-purpose programming language built on Crystal and LLVM that compiles each module strictly against dependency declarations rather than implementation bodies. Prebuilt module artifacts (`.iyimod`) carry interface types and compiled code so incremental rebuilds and agent context queries read only public declarations.

## Implementation notes

- Upstream public repository: [iyilang/iyi](https://github.com/iyilang/iyi).
- The compiler targets Linux (x86-64 glibc/musl and aarch64), macOS arm64, Windows x86-64, and WebAssembly (wasm32-wasi and freestanding wasm), and retains compatibility with Crystal `.cr` files.
- The `01-hello-world` files stage the upstream README `app/greeter` module in `code.iyi` and caller entry in `test.iyi` for maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Declaration-only modular compilation speeds incremental rebuilds substantially over whole-program Crystal compilation and trims agent prompt context.
- Cold full builds lag Go, concurrency does not run on wasm32, and opt-in modules such as `std/tls` have not yet received an independent security audit.
