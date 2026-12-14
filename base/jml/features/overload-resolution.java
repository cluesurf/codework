class OverloadResolution {
    //@ ensures \result.equals("int: " + value);
    //@ pure
    static String describe(int value) {
        return "int: " + value;
    }

    //@ requires value != null;
    //@ ensures \result.equals("text: " + value);
    //@ pure
    static String describe(String value) {
        return "text: " + value;
    }

    //@ ensures \result.equals("pair: " + (first + second));
    //@ pure
    static String describe(int first, int second) {
        return "pair: " + (first + second);
    }

    public static void main(String[] args) {
        System.out.println(describe(42));
        System.out.println(describe("hi"));
        System.out.println(describe(3, 4));
    }
}
