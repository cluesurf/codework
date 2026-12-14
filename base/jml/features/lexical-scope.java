class LexicalScope {
    /*@ spec_public @*/ static final int base = 10;

    //@ ensures \result == x + base;
    //@ pure
    static int addBase(int x) {
        return x + base;
    }

    static int caller() {
        int base = 100;
        //@ assert base == 100;
        return addBase(5);
    }

    public static void main(String[] args) {
        System.out.println(caller());
    }
}
