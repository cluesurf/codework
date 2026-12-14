// Compile directly to a standalone native binary:
//   patscc -O2 native-compilation.dats -o hello && ./hello
#include "share/atspre_staload.hats"

implement main0 () =
  println! ("Hello, Ada!")
