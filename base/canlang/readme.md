# Canlang

Canlang is a statically typed business-application language whose Rust compiler emits JavaScript for `workerd` and Cloudflare Workers. Packages declare records and access rules under `Given`, authorized operations and inline example tables under `When`, and derived pages and forms under `Then`.

## Implementation notes

- Upstream public repository: [veighnsche/canlang](https://github.com/veighnsche/canlang).
- Because Canlang compiles web and MCP business apps rather than standalone stdout CLI programs, `01-hello-world` provides a minimal `Given`/`When`/`Then` starter application checked with `can check`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Shared defaults for records, authentication, forms, and MCP tools remove repetitive application glue.
- Applications outside the business-workflow model require compiler or runtime extensions, and comparative token-cost advantages remain unmeasured.
