# Twelf

Twelf is a logical framework and logic programming system implementing the Edinburgh Logical Framework (LF). Deductive systems and relations are declared as dependent type families, while metatheorems are expressed as relations verified for mode consistency, output coverage, world subsumption, and structural termination via `%mode`, `%worlds`, and `%total`.

## Implementation notes

- Each benchmark keeps LF signatures, deductive relations, and `%total` metatheorem declarations in `code.elf`, while `test.elf` runs `%solve` queries and concrete derivation checks loaded together via `sources.cfg` in `twelf-server`.
- Natural number commutativity defines relational unary addition `plus` and checks `%total` proofs of `plus-z-right`, `plus-s-right`, and `plus-comm`.
- Sorted insertion formalizes `leq`, total comparison `cmp`, `sorted`, `insert`, and `member` as LF type families, proving totality for `insert-preserves-sorted` and both directions of `insert` membership.
- The mutual exclusion protocol models `phase`, `owner`, `state`, `safe`, `step`, and `reachable`, proving `safe-not-both-critical` into the uninhabited `false` family, `step-preserves-safe`, and `reachable-mutex` via `%total`.

## Trade-offs

- Higher-order abstract syntax and built-in coverage/termination checking make relational metatheory concise and clean.
- Expressing everyday functions relationally requires explicit output-mode arguments and lacks native polymorphic algebraic types or SMT automation.
