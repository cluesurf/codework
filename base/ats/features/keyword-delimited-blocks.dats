#include "share/atspre_staload.hats"

fun classify_sign (number: int): string =
  begin
    if number > 0 then "positive"
    else if number < 0 then "negative"
    else "zero"
  end

implement main0 () =
  let
    val positive = classify_sign (5)
    val negative = classify_sign (~2)
    val zero = classify_sign (0)
    val () = assertloc (positive = "positive")
    val () = assertloc (negative = "negative")
    val () = assertloc (zero = "zero")
  in
    println! (positive, ", ", negative, ", ", zero)
  end
