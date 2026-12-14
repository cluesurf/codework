// Compile to a standalone native binary via GraalVM Native Image:
// javac NativeCompilation.java && native-image NativeCompilation -o hello && ./hello
public class NativeCompilation {
    public static void main(String[] args) {
        System.out.println("Hello, Ada!");
    }
}
