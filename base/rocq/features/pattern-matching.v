From Coq Require Import String.
Open Scope string_scope.

Definition classify_score (score : nat) : string :=
  match score with
  | 100 => "perfect"
  | s =>
      match Nat.leb 80 s, Nat.leb 60 s with
      | true, _ => "strong"
      | false, true => "passing"
      | false, false => "retry"
      end
  end.

Example score_perfect : classify_score 100 = "perfect" := eq_refl.
Example score_strong : classify_score 88 = "strong" := eq_refl.
Example score_passing : classify_score 65 = "passing" := eq_refl.
Example score_retry : classify_score 42 = "retry" := eq_refl.
