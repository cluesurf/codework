# Formal Verification and Proof Domain Pack

Applies to proof assistants, program verifiers, specification languages, and model checkers (`rocq`, `agda`, `isabelle-hol`, `dafny`, `fstar`, `tlaplus`, `quint`, `alloy`, `promela`, etc.).

## Tasks
- `01-nat-commutativity`: Define unary or integer addition and prove/check commutativity (`a + b = b + a`) and identity (`a + 0 = a`).
- `02-sorted-insert`: Specify and verify/check an ordered insertion or binary search preserving sortedness and element membership.
- `03-state-machine-invariant`: Model a bounded two-process mutual exclusion or counter protocol and verify the safety invariant (`!(in_cs_1 && in_cs_2)` or `0 <= count <= max`).
