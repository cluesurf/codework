// Build a statically linked executable with zero external shared libraries:
//   koka -O2 --ccopts="-static" -o hello single-static-binary-distribution.kk
//   ldd ./hello -> not a dynamic executable
pub fun main() : console ()
  println("Hello, Ada!")
