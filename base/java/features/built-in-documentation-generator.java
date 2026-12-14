// Generate HTML API reference with: javadoc -d docs BuiltInDocumentationGenerator.java
public class BuiltInDocumentationGenerator {
    /**
     * Computes price including tax at the given fractional rate.
     *
     * @param price base amount before tax
     * @param rate fractional tax rate
     * @return total price with tax applied
     */
    public static double addTax(double price, double rate) {
        return price * (1.0 + rate);
    }

    public static void main(String[] args) {
        System.out.println(addTax(100.0, 0.08));
    }
}
