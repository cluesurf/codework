public class TypeErasure {
    record Box<T>(T value) {}

    static boolean sameRuntimeBox() {
        Box<Integer> intBox = new Box<>(1);
        Box<String> strBox = new Box<>("a");
        return intBox.getClass() == strBox.getClass();
    }

    public static void main(String[] args) {
        System.out.println(sameRuntimeBox());
    }
}
