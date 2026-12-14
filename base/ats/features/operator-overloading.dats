#include "share/atspre_staload.hats"

typedef vec2 = @{ x= int, y= int }

fun vec2_add (left: vec2, right: vec2): vec2 =
  @{ x= left.x + right.x, y= left.y + right.y }

overload + with vec2_add

implement main0 () = let
  val first: vec2 = @{ x= 1, y= 2 }
  val second: vec2 = @{ x= 3, y= 4 }
  val combined = first + second
  val () = assertloc (combined.x = 4 && combined.y = 6)
in
  println! ("Vec2(", combined.x, ", ", combined.y, ")")
end
