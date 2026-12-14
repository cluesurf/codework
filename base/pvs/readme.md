# PVS

PVS (Prototype Verification System) is a specification and verification environment combining typed higher-order logic, predicate subtyping, and automated decision procedures. Typechecking generates semantic Type Correctness Conditions (TCCs) that ensure termination, subtype membership, and total function domains before theorems are proved.

## Implementation notes

- Each benchmark places algebraic datatypes, recursive definitions, predicate subtypes, and specification theorems in `code.pvs`, while `test.pvs` imports `code` and states concrete ground lemmas for batch verification with `proveit`.
- Natural number commutativity defines an algebraic `unary` datatype (`zero`, `succ`) with structural measure `a BY <<` and states right identity, right successor distribution, and commutativity.
- Sorted insertion pairs `is_sorted` and `member_list` over `list[nat]` with a `sorted_list` predicate subtype `{xs: list[nat] | is_sorted(xs)}` so the return type of `insert_sorted` encodes sortedness directly as a TCC.
- The mutual exclusion protocol models process phases, lock ownership, single-step transitions, and bounded `n`-step reachability, deriving mutual exclusion for every reachable state.

## Trade-offs

- Predicate subtypes allow concise engineering specifications where invariants live directly inside function signatures.
- Because subtype checking is undecidable in general, typechecking generates proof obligations that must be discharged interactively or via automated strategies.
