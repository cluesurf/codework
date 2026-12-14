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

Example red_to_green : next_light Red = Green := eq_refl.
Example green_to_yellow : next_light Green = Yellow := eq_refl.
Example yellow_to_red : next_light Yellow = Red := eq_refl.
