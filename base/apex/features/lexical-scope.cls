public class LexicalScopeDemo {
    private static final Integer base = 10;

    public static Integer addBase(Integer x) {
        return x + base;
    }

    public static Integer caller() {
        Integer base = 100;
        return addBase(5);
    }
}
