#include "share/atspre_staload.hats"

// ATS2 char literals represent single-byte characters; multi-byte Unicode
// scalars such as Greek omega are decoded from UTF-8 into integer code points.
fun utf8_code_point {n:int | n >= 2} (text: string (n)): int = let
  val first_byte = char2u2int0 (string_get_at (text, i2sz 0))
  val second_byte = char2u2int0 (string_get_at (text, i2sz 1))
in
  ((first_byte - 192) * 64) + (second_byte - 128)
end

implement main0 () = let
  val letter: char = 'A'
  val letter_code = char2int0 (letter)
  val omega_code = utf8_code_point ("Ω")
  val () = assertloc (letter_code = 65)
  val () = assertloc (omega_code = 937)
in
  println! (letter_code, ", ", omega_code)
end
