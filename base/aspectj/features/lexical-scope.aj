public class LexicalScope {
    private static final int base = 10;

    static int addBase(int x) {
        return x + base;
    }

    public static int caller() {
        int base = 100;
        return addBase(5); // 15, not 105
    }
}
