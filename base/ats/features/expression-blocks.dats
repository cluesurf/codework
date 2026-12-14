#include "share/atspre_staload.hats"

implement main0 () = let
  val area =
    let
      val width = 6
      val height = 7
    in
      width * height
    end
  // 'width' and 'height' are unbound outside the lexical block above.
  val () = assertloc (area = 42)
in
  println! (area)
end
