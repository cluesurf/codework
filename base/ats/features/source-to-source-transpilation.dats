// Transpile ATS2 source into readable C with patsopt:
//   patsopt -o greet_dats.c -d source-to-source-transpilation.dats
//   cc -O2 -I"$PATSHOME" -I"$PATSHOME/ccomp/runtime" greet_dats.c -o greet && ./greet
#include "share/atspre_staload.hats"

fun greet (name: string): string = let
  val prefix = strptr2string (string0_append ("Hello, ", name))
in
  strptr2string (string0_append (prefix, "!"))
end

implement main0 () = let
  val message = greet ("Ada")
  val () = assertloc (message = "Hello, Ada!")
in
  println! (message)
end
