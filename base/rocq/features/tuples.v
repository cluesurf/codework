From Coq Require Import String.
Open Scope string_scope.

Definition pioneer : string * nat := ("Ada", 1843).

Example first_elem : fst pioneer = "Ada" := eq_refl.
Example second_elem : snd pioneer = 1843 := eq_refl.
