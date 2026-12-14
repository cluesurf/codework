public class NominalCompatibility {
    static class Account {
        final int id;
        Account(int id) { this.id = id; }
    }

    static class Customer {
        final int id;
        Customer(int id) { this.id = id; }
    }

    static String closeAccount(Account account) {
        return "closed:" + account.id;
    }

    public static String run() {
        return closeAccount(new Account(1));
    }
}
