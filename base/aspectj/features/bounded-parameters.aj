public class BoundedParameters {
    public static <T extends Comparable<T>> T largest(T first, T second) {
        return first.compareTo(second) >= 0 ? first : second;
    }

    public static void main(String[] args) {
        System.out.println(largest(7, 12));           // 12
        System.out.println(largest("apple", "pear")); // "pear"
    }
}
