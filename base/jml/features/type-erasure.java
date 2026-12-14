class TypeErasure {
    static final class Box<T> {
        final T item;
        Box(T item) { this.item = item; }
    }

    //@ ensures \result == true;
    //@ pure
    static boolean sameRuntimeBox() {
        Box<Integer> intBox = new Box<>(1);
        Box<String> stringBox = new Box<>("a");
        return intBox.getClass() == stringBox.getClass();
    }

    public static void main(String[] args) {
        System.out.println(sameRuntimeBox());
    }
}
