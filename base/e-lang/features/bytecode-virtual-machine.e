# E-on-Java compiles E modules to JVM bytecode via `rune`.
def hello(name :String) :String {
    return `Hello, $name!`
}

println(hello("Ada"))
