// Compile to portable JVM bytecode (.jar) and run on the Java Virtual Machine:
// flix build-jar && java -jar artifact/hello.jar
def hello(name: String): String =
    "Hello, ${name}!"

def main(): Unit \ IO =
    println(hello("Ada"))
