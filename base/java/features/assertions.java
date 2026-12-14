// Run with assertions enabled: java -ea Assertions.java
public class Assertions {
    static int positiveRatio(int numerator, int denominator) {
        assert denominator > 0 : "denominator must be positive";
        return numerator / denominator;
    }

    public static void main(String[] args) {
        System.out.println(positiveRatio(10, 2));
    }
}
