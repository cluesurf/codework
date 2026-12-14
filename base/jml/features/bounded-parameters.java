class BoundedParameters {
    /*@ public normal_behavior
      @   requires first != null && second != null;
      @   ensures \result == first || \result == second;
      @   pure
      @*/
    static <T extends Comparable<T>> T largest(T first, T second) {
        return first.compareTo(second) >= 0 ? first : second;
    }

    static final class Token { }

    public static void main(String[] args) {
        System.out.println(largest(7, 12));
        System.out.println(largest("apple", "pear"));
        // largest(new Token(), new Token()); // compile error: Token does not implement Comparable
    }
}
