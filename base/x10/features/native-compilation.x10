// Compile directly to a standalone native binary with Native X10 (C++ backend):
// x10c++ -o hello native-compilation.x10 && ./hello
public class Hello {
    public static def main(args: Rail[String]) {
        Console.OUT.println("Hello, Ada!");
    }
}
