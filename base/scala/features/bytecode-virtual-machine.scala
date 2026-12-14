// Compile to portable JVM bytecode (.jar) and run on the JVM:
// scala-cli package bytecode-virtual-machine.scala -o hello.jar && java -jar hello.jar
def hello(name: String): String =
  s"Hello, $name!"

@main def run(): Unit =
  println(hello("Ada"))
