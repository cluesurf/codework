# Isabelle/Isar

Isabelle/Isar is the structured declarative proof language built inside Isabelle. Instead of chaining opaque sequential tactic steps, proofs declare explicit local variables, assumptions, intermediate claims, and goals with `fix`, `assume`, `have`, `also`, `finally`, and `show` blocks checked by the Isabelle kernel.

## Implementation notes

- Each benchmark puts all definitions and structured `proof ... qed` arguments in `Code.thy`, while `Test.thy` imports `Code` and checks concrete theorem instances and evaluations.
- Natural number commutativity writes equational calculation chains (`also have ... finally show ?case`) for right identity, right successor distribution, and commutativity over a unary `unary` type.
- Sorted insertion splits `is_sorted.induct` cases explicitly and branches with `proof (cases "x \<le> a")` so every intermediate ordering step is stated directly in the proof text.
- The mutual exclusion protocol proves invariant preservation by explicit case analysis over each of the six transitions in `step.induct`, followed by reflexive-transitive induction with `rtranclp_induct`.

## Trade-offs

- Explicit intermediate goals make proofs readable as mathematical documents and resilient to tactic changes across Isabelle releases.
- Writing structured `have`/`show` blocks takes more lines than single-line automated `by auto` calls on routine lemmas.
