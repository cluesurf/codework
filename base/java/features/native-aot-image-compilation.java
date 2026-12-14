// Compile ahead of time into an instant-start native image with no external JVM:
// javac NativeAotImageCompilation.java && native-image --no-fallback NativeAotImageCompilation -o hello
public class NativeAotImageCompilation {
    public static void main(String[] args) {
        System.out.println("Hello, Ada!");
    }
}
