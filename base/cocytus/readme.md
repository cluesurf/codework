# Cocytus

Cocytus is a deterministic esoteric stack-machine language by Alexandru Moraru structured around Dante's ninth circle (Caina, Antenora, Ptolomaea, Judecca). It computes with exact normalized dyadic rationals and finite Conway cuts, enforces per-address memory access budgets that freeze memory cells after N accesses, commits a deterministic 640x400 raster, and proves a three-stage byte-identical self-hosted compiler fixed point.

## Implementation notes

- Upstream public repository: [fireside25a-beep/Cocytus](https://github.com/fireside25a-beep/Cocytus).
- Single C stage-zero trust seed (`bootstrap/cocytus_seed.c`) hosts the COC1 VM, exact arithmetic engine, and optional X11 presenter while the canonical compiler core compiles itself through stages 1, 2, and 3.
- Licensed under Apache-2.0.

## Trade-offs

- Combines esoteric constraints with genuine exact arithmetic, fail-closed bounds, and verified self-hosting.
- Line-oriented 48-byte VM instructions and freezing memory cells are deliberately inconvenient for ordinary programming.
