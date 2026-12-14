public class BooleanValues {
    public static void main(String[] args) {
        boolean isReady = true;
        boolean hasError = false;
        // Integers like `if (1)` are rejected; conditions strictly require boolean.
        System.out.println((isReady && !hasError) + " " + (!isReady || hasError) + " " + (3 > 5));
    }
}
