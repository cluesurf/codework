From Coq Require Import Floats.
Open Scope float_scope.

Inductive Shape : Type :=
| Circle : float -> Shape
| Rectangle : float -> float -> Shape.

Definition pi : float := 3.141592653589793.

Definition area (shape : Shape) : float :=
  match shape with
  | Circle radius => pi * radius * radius
  | Rectangle width height => width * height
  end.

Example rect_area : PrimFloat.eqb (area (Rectangle 3.0 4.0)) 12.0 = true := eq_refl.
Example circle_area_pos : PrimFloat.ltb 12.566 (area (Circle 2.0)) = true := eq_refl.
