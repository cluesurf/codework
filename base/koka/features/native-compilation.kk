// Compile directly to a standalone native binary:
//   koka -O2 -o hello native-compilation.kk && ./hello
pub fun main() : console ()
  println("Hello, Ada!")
