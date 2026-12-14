public class NominalDemo {
    public class AccountRecord { public Integer id; }
    public class CustomerRecord { public Integer id; }

    // Accepts only AccountRecord; passing CustomerRecord fails compile-time typing
    public static Integer closeAccount(AccountRecord account) {
        return account.id;
    }
}
