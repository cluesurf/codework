import java.math.BigInteger;

class ArbitraryPrecisionIntegers {
    /*@ public normal_behavior
      @   requires n >= 0;
      @   ensures \result != null;
      @   pure
      @*/
    static BigInteger factorial(int n) {
        BigInteger product = BigInteger.ONE;
        for (int i = 2; i <= n; i++) {
            product = product.multiply(BigInteger.valueOf(i));
        }
        return product;
    }

    public static void main(String[] args) {
        BigInteger power = BigInteger.TWO.pow(100);
        System.out.println(power);
        System.out.println(factorial(30));
    }
}
