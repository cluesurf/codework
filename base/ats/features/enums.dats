#include "share/atspre_staload.hats"

datatype traffic_light =
  | Red of ()
  | Yellow of ()
  | Green of ()

fun next_light (light: traffic_light): traffic_light =
  case+ light of
  | Red () => Green ()
  | Green () => Yellow ()
  | Yellow () => Red ()

fun light_name (light: traffic_light): string =
  case+ light of
  | Red () => "Red"
  | Yellow () => "Yellow"
  | Green () => "Green"

implement main0 () = let
  val after_red = light_name (next_light (Red ()))
  val after_green = light_name (next_light (Green ()))
  val after_yellow = light_name (next_light (Yellow ()))
  val () = assertloc (after_red = "Green")
  val () = assertloc (after_green = "Yellow")
  val () = assertloc (after_yellow = "Red")
in
  println! (after_red, ", ", after_green, ", ", after_yellow)
end
