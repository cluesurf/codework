class CheckedArithmetic {
    /*@ public behavior
      @   requires a >= 0 && a <= 255 && b >= 0 && b <= 255;
      @   ensures a + b <= 255 ==> \result == a + b;
      @   signals (ArithmeticException) a + b > 255;
      @*/
    static int checkedAddU8(int a, int b) {
        int sum = Math.addExact(a, b);
        if (sum > 255) {
            throw new ArithmeticException("u8 overflow");
        }
        return sum;
    }

    public static void main(String[] args) {
        System.out.println(checkedAddU8(200, 50));
        try {
            checkedAddU8(250, 10);
        } catch (ArithmeticException error) {
            System.out.println(error.getMessage());
        }
    }
}
