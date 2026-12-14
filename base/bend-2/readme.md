# Bend 2

Bend 2 is a dependently typed functional programming and proof language targeting parallel interaction combinator runtimes (HVM). It combines Python-like indentation syntax with explicit dependent types, built-in propositional equality (`T{a == b}`), `rewrite`/`finally` proof terms, and structural termination checking.

## Implementation notes

- Each benchmark keeps pure algebraic datatypes, total recursive functions, and equality proofs in `code.bend`, while `test.bend` imports `code` and instantiates concrete verification witnesses checked by `bend check`.
- Natural number commutativity uses Bend 2's built-in unary `Nat` (`0n`, `1n + p`) with `rewrite` and `finally` to prove `add_zero_left`, `add_zero_right`, `add_succ_right`, and `add_commutativity`.
- Sorted insertion defines `NatList`, `less_or_equal`, `is_sorted`, `insert_sorted`, and `member`, proving sortedness preservation (`Bool{is_sorted(insert_sorted(x, xs)) == True{}}`) and bidirectional membership equivalence.
- The mutual exclusion protocol models process phases, lock ownership, transitions, and action traces, proving `Bool{mutual_exclusion(run_trace(initial_state(), actions)) == True{}}` by induction on `actions`.

## Trade-offs

- Dependently typed proofs and parallel functional programs share one concise syntax and uniform evaluator.
- Bend 2 is an active prototype language whose module conventions, standard library, and proof ergonomics continue to evolve.
