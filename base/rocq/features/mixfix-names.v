Definition choose {A : Type} (cond : bool) (t f : A) : A :=
  match cond with
  | true => t
  | false => f
  end.

Declare Scope mixfix_scope.
Delimit Scope mixfix_scope with mixfix.

Notation "'if' c 'then' t 'else' f" := (choose c t f)
  (at level 200) : mixfix_scope.

Example mixfix_true : (if true then 10 else 20)%mixfix = 10 := eq_refl.
Example mixfix_false : (if false then 10 else 20)%mixfix = 20 := eq_refl.
