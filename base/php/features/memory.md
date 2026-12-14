# PHP Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://www.php.net/docs.php

Guarantee spatial and temporal memory safety statically without tracing collection.

## Copy on write

- Feature slug: `copy-on-write`
- Support: built in

Share backing storage until a mutation requires separation.

## Cycle detecting reference counting

- Feature slug: `cycle-detecting-reference-counting`
- Support: built in

Combine deterministic reference counting with automatic cycle reclamation.
