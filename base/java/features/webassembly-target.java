// Compile to WebAssembly with TeaVM or GraalVM Wasm (native-image --tool:svm-wasm)
// Exported function add(20, 22) returns 42.
public class WebassemblyTarget {
    public static int add(int a, int b) {
        return a + b;
    }

    public static void main(String[] args) {
        System.out.println(add(20, 22));
    }
}
