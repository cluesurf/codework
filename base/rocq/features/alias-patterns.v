Definition inspect (pair : nat * nat) : nat * (nat * nat) :=
  match pair with
  | (x, y) as whole => (x + y, whole)
  end.

Example inspect_first : inspect (3, 7) = (10, (3, 7)) := eq_refl.
Example inspect_second : inspect (0, 5) = (5, (0, 5)) := eq_refl.
