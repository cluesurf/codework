# HCL

HCL (HashiCorp Configuration Language) is a structured configuration syntax that combines labeled blocks, typed attributes, and embedded expressions while preserving a direct mapping to JSON.

## Implementation notes

- Pure HCL2 configuration blocks live in `code.hcl` and are parsed to JSON by `hcl2json` inside `test.sh`.
- Service defaults and environment overrides use labeled `environment` blocks alongside a shared `defaults` block.
- Policy validation separates declarative constraint thresholds from valid and invalid `fixture` blocks verified by the harness.
- The build DAG uses labeled `stage` blocks with explicit `depends_on`, `inputs`, and `outputs` lists.

## Trade-offs

- Labeled blocks and comments read cleanly for human operators while remaining unambiguous for automated tools.
- Standalone HCL provides syntax and structural decoding only, so host applications must supply schema enforcement and evaluation semantics.
