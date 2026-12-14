class Token {}

class BoundedParameters {
    def static <T extends Comparable<T>> T largest(T first, T second) {
        if (first.compareTo(second) >= 0) first else second
    }

    def static void main(String[] args) {
        println(largest(7, 12))           // 12
        println(largest("apple", "pear")) // pear
        // largest(new Token, new Token) // compile error: Token does not implement Comparable
    }
}
