# ArchLang

ArchLang is an open-source MIT floor-plan-as-code domain-specific language implemented in TypeScript. It compiles declarative `.arch` descriptions of walls, rooms, openings, furniture, and witness dimensions into dimensioned SVG, DXF, and PDF drawings with geometric linting and validation.

## Implementation notes

- Upstream public repository: [ChanMeng666/archlang](https://github.com/ChanMeng666/archlang).
- ArchLang ships an npm CLI (`@chanmeng666/archlang`), browser playground, VS Code and Open VSX extensions, and an MCP server. The `01-hello-world` files use the canonical `examples/studio.arch` floor plan.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Text-first plans are diffable, reproducible, and easy for coding agents to iterate on with structured JSON validation findings.
- The language focuses strictly on architectural floor plans rather than general parametric 3D CAD or regulated building-code sign-off.
