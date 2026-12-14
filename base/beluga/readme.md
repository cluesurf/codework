# Beluga

Beluga is a dependently typed programming and proof environment based on contextual modal type theory. Object languages and deductive systems are encoded in an Edinburgh Logical Framework (LF) layer, while inductive proofs are written as total recursive functions over contextual objects `[ |- T]` verified for coverage and structural termination with `/ total ... /`.

## Implementation notes

- Each benchmark keeps LF type families and total recursive proof functions in `code.bel`, while `test.bel` instantiates concrete contextual derivations and invokes the checked functions via `beluga {code} {source}`.
- Natural number commutativity encodes unary `nat` and `plus` in LF and proves `plus_z_left`, `plus_z_right`, `plus_s_right`, and `plus_comm` by structural recursion over closed contextual terms.
- Sorted insertion encodes `leq`, `natlist`, `sorted`, `insert`, `member`, and `or_mem` in LF, proving totality for `insert_preserves_sorted`, `insert_member_self`, `insert_member_old`, and `insert_member_inv`.
- The mutual exclusion protocol models `phase`, `owner`, `state`, `safe`, `step`, and `reachable` in LF and proves `safe_not_both_critical`, `step_preserves_safe`, `reachable_safe`, and `reachable_mutex` into the empty LF type `false`.

## Trade-offs

- Separating the LF specification layer from the contextual modal computation layer gives clean substitution and context reasoning for metatheory.
- Writing explicit contextual brackets `[ |- ...]` and relational encodings adds ceremony for arithmetic and data-structure proofs without binders.
