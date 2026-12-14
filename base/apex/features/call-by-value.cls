public class CallByValueDemo {
    public static Integer addTenLocally(Integer amount) {
        amount = amount + 10;
        return amount;
    }

    public static List<Integer> run() {
        Integer price = 50;
        Integer updated = addTenLocally(price);
        return new List<Integer>{ updated, price };
    }
}
