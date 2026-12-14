// Build a fully statically linked executable with zero shared libraries:
//   patscc -O2 -static single-static-binary-distribution.dats -o hello
//   ldd ./hello && ./hello
#include "share/atspre_staload.hats"

implement main0 () =
  println! ("Hello, Ada!")
