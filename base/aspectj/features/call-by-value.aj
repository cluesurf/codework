public class CallByValue {
    static int addTenLocally(int amount) {
        amount = amount + 10;
        return amount;
    }

    public static int[] run() {
        int price = 50;
        int updated = addTenLocally(price);
        return new int[] { updated, price }; // { 60, 50 }
    }
}
