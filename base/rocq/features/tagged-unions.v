From Coq Require Import Floats.
Open Scope float_scope.

Inductive Shape : Type :=
| Circle : float -> Shape
| Rect : float -> float -> Shape.

Definition area (shape : Shape) : float :=
  match shape with
  | Circle radius => 3.141592653589793 * radius * radius
  | Rect width height => width * height
  end.

Example area_rect : (area (Rect 3.0 4.0) =? 12.0) = true := eq_refl.
Example area_circle : (area (Circle 2.0) >? 12.566) = true := eq_refl.
