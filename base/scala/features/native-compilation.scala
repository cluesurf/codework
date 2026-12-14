// Compile to a standalone native binary with Scala Native:
// scala-cli --power package --native native-compilation.scala -o hello && ./hello
@main def run(): Unit =
  println("Hello, Ada!")
