public class NominalCompatibility {
    record Account(int id) {}
    record Customer(int id) {}

    static String closeAccount(Account account) {
        return "closed-" + account.id();
    }

    public static void main(String[] args) {
        // closeAccount(new Customer(1)) is rejected at compile time despite identical fields.
        System.out.println(closeAccount(new Account(1)));
    }
}
