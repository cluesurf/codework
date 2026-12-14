# Dafny

Dafny is a verification-aware imperative and functional language that compiles specifications, contracts, ghost lemmas, and loop invariants through Boogie to the Z3 SMT solver before emitting code for C#, Go, Java, JavaScript, or Python.

## Implementation notes

- Each benchmark keeps datatypes, pure functions, predicates, and proved `lemma` declarations in `code.dfy`, while `test.dfy` includes `code.dfy` and checks concrete verification methods and assertions via `dafny verify`.
- Natural number commutativity defines an algebraic `Unary` datatype and proves right identity, right successor distribution, and commutativity by structural recursion with explicit `decreases` clauses.
- Sorted insertion uses Dafny's built-in `seq<int>` and `multiset` types to prove both sortedness preservation (`IsSorted`) and exact element membership (`y in InsertSorted(x, xs) <==> y == x || y in xs`).
- The mutual exclusion protocol models actions and finite traces over `ProtocolState`, proving that every reachable state from `InitialState()` preserves the lock-ownership invariant and mutual exclusion.

## Trade-offs

- Built-in contracts, ghost code, and automated SMT discharge make everyday algorithm verification concise and familiar to imperative programmers.
- Quantified sequence and heap properties can be sensitive to Z3 trigger selection and solver timeouts on larger proofs.
