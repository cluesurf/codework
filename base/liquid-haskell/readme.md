# Liquid Haskell

Liquid Haskell extends GHC Haskell with SMT-checked refinement types written in `{-@ ... @-}` annotations. Using reflection (`--reflection`) and Proof by Logical Evaluation (`--ple`), ordinary Haskell functions double as logical specifications whose equational and structural invariants are verified at compile time by Z3.

## Implementation notes

- Each benchmark places algebraic types, reflected functions, and refinement-typed proof terms in `Code.hs`, while `Test.hs` imports `Code` and checks concrete refined specifications and runtime assertions.
- Natural number commutativity reflects `addUnary` over `Unary` and proves `addZeroLeft`, `addZeroRight`, `addSuccRight`, and `addCommutativity` using structural recursion discharged by PLE.
- Sorted insertion defines a `SortedList` refinement alias `{ xs:IntList | isSorted xs }` and proves both `insertPreservesSorted` and bidirectional `insertMembership`.
- The mutual exclusion protocol reflects `stepAction` and `runTrace` over `ProtocolState` and proves that every reachable trace preserves `safetyInvariant` and `mutualExclusion`.

## Trade-offs

- Refinement annotations integrate directly into existing GHC Haskell codebases without changing the runtime representation or compiler backend.
- Proof obligations rely on termination checking and SMT solver heuristics, which can require explicit recursive hints on complex inductive theorems.
