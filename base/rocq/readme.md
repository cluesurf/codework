# Rocq

Rocq (formerly Coq) is an interactive proof assistant based on the Calculus of Inductive Constructions. A compact OCaml kernel verifies proof terms produced by tactic scripts, functional definitions, and inductive types, and supports code extraction to OCaml, Haskell, and Scheme.

## Implementation notes

- Each benchmark keeps pure inductive definitions, specifications, and `Qed`-checked proofs in `code.v`, while `test.v` imports the compiled module via `From Bench Require Import code.`, checks concrete proof terms, and audits axiom usage with `Print Assumptions`.
- All three tasks are self-contained over the built-in `Init` prelude so compilation avoids version-specific library path differences between Coq 8 and Rocq 9.
- Natural number commutativity proves right identity and right successor distribution by structural induction on a unary `Unary` type.
- Sorted insertion proves both sortedness preservation and bidirectional element membership over a total boolean comparator.
- The two-process mutual exclusion benchmark pairs an explicit lock-ownership invariant with reflexive-transitive reachability to derive mutual exclusion for all reachable states.

## Trade-offs

- Machine-checked proof terms provide strong kernel soundness guarantees with minimal trusted code.
- Explicit induction and manual rewriting require more script volume than SMT-backed verifiers on arithmetic and array obligations.
