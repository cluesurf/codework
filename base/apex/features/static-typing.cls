public class Pricing {
    public static Integer lineTotal(Integer unitPrice, Integer quantity) {
        return unitPrice * quantity;
    }

    // Passing a String such as lineTotal('15', 3) is rejected at compile time
    public static Integer sample() {
        return lineTotal(15, 3);
    }
}
