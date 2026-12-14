From Coq Require Import Floats.
Open Scope float_scope.

Inductive Shape : Type :=
| Circle : float -> Shape
| Rect : float -> float -> Shape.

Definition area (shape : Shape) : float :=
  match shape with
  | Circle r => 3.14159 * r * r
  | Rect w h => w * h
  end.

Example rect_twelve : (area (Rect 3.0 4.0) =? 12.0) = true := eq_refl.
Example circle_two : (area (Circle 2.0) =? 12.56636) = true := eq_refl.
