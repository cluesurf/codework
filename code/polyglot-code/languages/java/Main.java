public class Main {
    static long fact(int n) { return n <= 1 ? 1 : n * fact(n - 1); }

    public static void main(String[] args) {
        System.out.println("Hello, World! - Rayyan Anwar");
        StringBuilder sb = new StringBuilder();
        long a = 0, b = 1;
        for (int i = 0; i < 10; i++) {
            sb.append(a).append(i < 9 ? " " : "");
            long t = a + b; a = b; b = t;
        }
        System.out.println("Fibonacci(10): " + sb);
        System.out.println("Factorial(5): " + fact(5));
    }
}
