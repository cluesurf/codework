public class StaticTyping {
    public static int lineTotal(int unitPrice, int quantity) {
        return unitPrice * quantity;
    }

    public static void main(String[] args) {
        int total = lineTotal(15, 3);
        System.out.println(total); // 45
    }
}
