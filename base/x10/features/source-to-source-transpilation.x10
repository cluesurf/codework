// Transpile X10 source into readable Java (.java) or C++ (.cc/.h) target source:
// x10c -c -d out source-to-source-transpilation.x10
// x10c++ -c -d out source-to-source-transpilation.x10
public class Greet {
    public static def greet(name: String): String {
        return "Hello, " + name + "!";
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(greet("Ada"));
    }
}
