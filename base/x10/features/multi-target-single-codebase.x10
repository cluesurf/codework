// Compile the exact same X10 source to both JVM bytecode and a native C++ binary:
// Managed X10 (JVM): x10c -o greet.jar multi-target-single-codebase.x10 && x10 -cp greet.jar Greet
// Native X10 (C++):  x10c++ -o greet multi-target-single-codebase.x10 && ./greet
public class Greet {
    public static def greet(name: String): String {
        return "Hello, " + name + "!";
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(greet("Ada"));
    }
}
