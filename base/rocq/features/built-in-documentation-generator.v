From Coq Require Import Floats.
Open Scope float_scope.

(** [add_tax price rate] adds fractional tax [rate] onto [price].
    Generate HTML API docs with:
      coqdoc --html AddTax.v *)
Definition add_tax (price rate : float) : float :=
  price * (1.0 + rate).

Example tax_check : PrimFloat.ltb 107.99 (add_tax 100.0 0.08) = true := eq_refl.
