// Compile to portable JVM bytecode (.jar) and run on the JVM via Managed X10:
// x10c -o hello.jar bytecode-virtual-machine.x10 && x10 -cp hello.jar Hello
public class Hello {
    public static def main(args: Rail[String]) {
        Console.OUT.println("Hello, Ada!");
    }
}
