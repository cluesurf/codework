public class TypeErasure {
    static class Box<T> {
        final T value;
        Box(T value) { this.value = value; }
    }

    public static boolean sameRuntimeBox() {
        Box<Integer> ints = new Box<>(1);
        Box<String> strings = new Box<>("a");
        return ints.getClass() == strings.getClass();
    }
}
