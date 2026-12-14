class PrefixApplication {
    //@ ensures \result == a + b;
    //@ pure
    static int add(int a, int b) {
        return a + b;
    }

    //@ ensures \result == a * b;
    //@ pure
    static int multiply(int a, int b) {
        return a * b;
    }

    //@ ensures \result == (a + b) * c;
    //@ pure
    static int computeScaled(int a, int b, int c) {
        return multiply(add(a, b), c);
    }

    public static void main(String[] args) {
        System.out.println(computeScaled(3, 4, 5) + " " + computeScaled(2, 6, 3));
    }
}
