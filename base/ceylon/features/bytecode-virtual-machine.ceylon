// Compile to a portable JVM bytecode module archive (.car) and execute on the JVM:
// ceylon compile hello
// ceylon run hello/1.0.0

shared String greet(String name) => "Hello, ``name``!";

shared void run() {
    print(greet("Ada"));
}
