public class CallByValue {
    static int addTenLocally(int amount) {
        amount = amount + 10;
        return amount;
    }

    public static void main(String[] args) {
        int price = 50;
        int returned = addTenLocally(price);
        System.out.println("returned=" + returned + " caller=" + price);
    }
}
