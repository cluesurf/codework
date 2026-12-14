# Keel

Keel is a self-hosted backend systems programming language by Mark Probst that compiles to C11 and native binaries with no garbage collector, no lifetime annotations, and compile-time data-race rejection.

## Implementation notes

- Upstream public repository: [schani/keel](https://github.com/schani/keel) and presentation [schani.github.io/keel/keel-presentation.html](https://schani.github.io/keel/keel-presentation.html).
- Bootstraps from a Rust stage-0 compiler to byte-identical stage-1 and stage-2 C11 outputs, with a C11 ARM64 kqueue fiber runtime, wire-validated `schema` types, `Secret[T]`, and compile-time checked SQL strings.
- Includes Zed Tree-sitter highlights and benchmark ports of NATS, Meilisearch, and TechEmpower.

## Trade-offs

- Produces sub-megabyte server binaries with arena/affine/ARC memory safety and colorless fibers.
- Currently targets ARM64 macOS in its bootstrap build and does not yet carry an explicit license file.
