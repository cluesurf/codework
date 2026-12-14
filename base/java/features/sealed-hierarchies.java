public class SealedHierarchies {
    sealed interface Payment permits Cash, Card {}
    record Cash(int amount) implements Payment {}
    record Card(int amount, String lastFour) implements Payment {}

    static int fee(Payment payment) {
        return switch (payment) {
            case Cash c -> 0;
            case Card c -> (c.amount() * 3) / 100;
        };
    }

    public static void main(String[] args) {
        System.out.println(fee(new Cash(100)) + " " + fee(new Card(100, "4242")));
    }
}
