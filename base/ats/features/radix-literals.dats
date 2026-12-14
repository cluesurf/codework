#include "share/atspre_staload.hats"

// ATS2 supports decimal, C-style 0-prefixed octal, and 0x-prefixed hex literals;
// C binary literals pass through $extval when targeting GCC or Clang.
implement main0 () = let
  val from_binary: int = $extval (int, "0b101010")
  val from_octal: int = 052
  val from_hex: int = 0x2A
  val () = assertloc (from_binary = 42)
  val () = assertloc (from_octal = 42)
  val () = assertloc (from_hex = 42)
in
  println! (from_binary, ", ", from_octal, ", ", from_hex)
end
