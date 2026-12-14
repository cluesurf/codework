Inductive TrafficLight : Type :=
| Red
| Yellow
| Green.

Definition next_light (light : TrafficLight) : TrafficLight :=
  match light with
  | Red => Green
  | Green => Yellow
  | Yellow => Red
  end.

Example all_transitions :
  (next_light Red, next_light Green, next_light Yellow) = (Green, Yellow, Red) :=
  eq_refl.

(* Omitting any constructor fails exhaustiveness checking at compile time. *)
Fail Definition incomplete (light : TrafficLight) : TrafficLight :=
  match light with
  | Red => Green
  | Green => Yellow
  end.
