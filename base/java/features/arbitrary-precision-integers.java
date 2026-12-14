import java.math.BigInteger;

public class ArbitraryPrecisionIntegers {
    static BigInteger factorial(int n) {
        BigInteger product = BigInteger.ONE;
        for (int i = 2; i <= n; i++) {
            product = product.multiply(BigInteger.valueOf(i));
        }
        return product;
    }

    public static void main(String[] args) {
        System.out.println(BigInteger.TWO.pow(100));
        System.out.println(factorial(30));
    }
}
