public class BoundedParameters {
    static <T extends Comparable<T>> T largest(T first, T second) {
        return first.compareTo(second) >= 0 ? first : second;
    }

    public static void main(String[] args) {
        // Passing a non-Comparable type to largest(...) fails compilation.
        System.out.println(largest(7, 12) + " " + largest("apple", "pear"));
    }
}
