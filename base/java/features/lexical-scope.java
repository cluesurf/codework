public class LexicalScope {
    static final int base = 10;

    static int addBase(int x) {
        return x + base;
    }

    static int callWithLocalBase() {
        int base = 100;
        return addBase(5);
    }

    public static void main(String[] args) {
        System.out.println(callWithLocalBase());
    }
}
