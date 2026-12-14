class NominalCompatibility {
    static final class Account {
        /*@ spec_public @*/ final int id;
        Account(int id) { this.id = id; }
    }

    static final class Customer {
        final int id;
        Customer(int id) { this.id = id; }
    }

    //@ requires account != null;
    //@ ensures \result.equals("closed-" + account.id);
    //@ pure
    static String closeAccount(Account account) {
        return "closed-" + account.id;
    }

    public static void main(String[] args) {
        System.out.println(closeAccount(new Account(1)));
        // closeAccount(new Customer(1)); // compile-time nominal type error
    }
}
