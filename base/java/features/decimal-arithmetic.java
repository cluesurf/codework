import java.math.BigDecimal;

public class DecimalArithmetic {
    public static void main(String[] args) {
        BigDecimal sum = new BigDecimal("0.1").add(new BigDecimal("0.2"));
        boolean exact = sum.compareTo(new BigDecimal("0.3")) == 0;
        BigDecimal total = new BigDecimal("19.99").multiply(new BigDecimal("3"));
        System.out.println(exact);
        System.out.println(total);
    }
}
