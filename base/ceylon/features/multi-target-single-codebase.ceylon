// Compile one shared Ceylon source tree to both JVM bytecode and JavaScript:
// ceylon compile demo && ceylon run demo/1.0.0
// ceylon compile-js demo && ceylon run-js demo/1.0.0

shared String greet(String name) => "Hello, ``name``!";

shared void run() {
    print(greet("Ada"));
}
