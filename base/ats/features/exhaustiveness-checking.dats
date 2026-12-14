#include "share/atspre_staload.hats"

datatype traffic_light =
  | Red of ()
  | Yellow of ()
  | Green of ()

// 'case+' enforces static exhaustiveness: omitting any constructor fails compilation.
fun next_light (light: traffic_light): traffic_light =
  case+ light of
  | Red () => Green ()
  | Green () => Yellow ()
  | Yellow () => Red ()

implement main0 () = let
  val () = case+ next_light (Red ()) of
    | Green () => ()
    | Red () => assertloc (false)
    | Yellow () => assertloc (false)
  val () = case+ next_light (Green ()) of
    | Yellow () => ()
    | Red () => assertloc (false)
    | Green () => assertloc (false)
  val () = case+ next_light (Yellow ()) of
    | Red () => ()
    | Yellow () => assertloc (false)
    | Green () => assertloc (false)
in
  println! ("exhaustive")
end
