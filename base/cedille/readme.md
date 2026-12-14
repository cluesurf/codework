# Cedille

Cedille is a dependently typed proof assistant implementing the Calculus of Dependent Lambda Eliminations (CDLE). It extends the impredicative Calculus of Constructions with implicit products (`∀`), dependent intersections (`ι`), and untyped Kleene equality (`{ a ≃ b }`, `β`, `ρ`, `δ`) so inductive datatypes and induction principles are derived purely as lambda encodings without built-in inductive primitives.

## Implementation notes

- Each benchmark keeps pure lambda-encoded types, eliminators, functions, and equality proofs in `code.ced`, while `test.ced` imports `code` and instantiates concrete verification witnesses checked by `cedille`.
- Natural number commutativity derives `Nat` as the dependent intersection of Church numerals `cNat` and `IndNat`, proving `addZeroLeft`, `addZeroRight`, `addSuccRight`, and `addCommutativity` with `β` and `ρ`.
- Sorted insertion uses Cedille's derived inductive encodings (`Bool`, `Nat`, `NatList`) with `lessOrEqual`, `isSorted`, `insertSorted`, and `member`, proving sortedness preservation and membership equivalence.
- The mutual exclusion protocol encodes `ProcessPhase`, `LockOwner`, `ProtocolState`, `Action`, and `ActionList` as pure lambda terms with induction principles, proving `invariantImpliesMutex`, `stepPreservesInvariant`, and `reachableMutualExclusion`.

## Trade-offs

- Deriving inductive types inside a small pure type theory keeps the logical kernel tiny and eliminates primitive datatype schemes from the metatheory.
- Writing explicit dependent-intersection encodings and equality rewrites requires more ceremony than languages with native algebraic types and pattern matching.
