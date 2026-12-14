# F*

F* is a proof-oriented ML-family language uniting dependent types, refinement types, user-defined effects, and SMT-backed verification via Z3. Verified programs extract to OCaml, F#, C (through KaRaMeL), or WebAssembly while erasing ghost proofs at extraction time.

## Implementation notes

- Each benchmark keeps pure algebraic datatypes, total recursive functions (`Tot`), and ghost `Lemma` proofs in `Code.fst`, while `Test.fst` opens `Code` and verifies concrete assertions and lemma applications.
- Natural number commutativity defines `unary` with explicit `decreases` termination metrics and proves right identity, right successor distribution, and commutativity via recursive `Lemma` calls.
- Sorted insertion uses F* refinement types (`xs:list nat{is_sorted xs}`) alongside `insert_preserves_sorted` and bidirectional `insert_membership` lemmas over `mem`.
- The mutual exclusion protocol models actions and finite traces with `Tot` transitions, proving single-step invariant preservation and universal mutual exclusion across arbitrary traces (`reachable_mutual_exclusion`).

## Trade-offs

- Combining dependent types with automated Z3 discharge eliminates boilerplate proofs for arithmetic and list manipulation.
- Large proofs with complex quantifiers can become sensitive to SMT fuel limits and solver context stability.
