# Axis

Axis is a Rust-implemented backend API language designed specifically for small 1B to 7B parameter models. Twelve indentation-scoped top-level keywords (`SHAPE`, `SOURCE`, `REALM`, `FLOW`, `SAGA`, `SURFACE`, `POLICY`, `SERVICE`, `MIGRATE`, `STREAM`, `FUNC`, `STORAGE`) either compile to SQL, Rust/axum, OpenAPI, and SDK artifacts or run directly from the AST via `axis --serve`, while `axis --logit-masks` exports grammar masks for constrained decoding.

## Implementation notes

- Upstream public repository: [vmelnic/axis](https://github.com/vmelnic/axis).
- Because Axis models HTTP endpoints and backend flows rather than standalone CLI stdout programs, `01-hello-world` supplies starter `.axis` `FUNC` and `FLOW` declarations checked via `axis`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- An LL(1) prefix grammar with exported logit masks eliminates syntactic invalidity at token-generation time.
- Scope is intentionally confined to backend APIs, and the repository currently declares MIT in Cargo.toml without a top-level LICENSE file.
