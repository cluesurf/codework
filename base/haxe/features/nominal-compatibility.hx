class Account {
    public final id:Int;

    public function new(id:Int) {
        this.id = id;
    }
}

class Customer {
    public final id:Int;

    public function new(id:Int) {
        this.id = id;
    }
}

class Main {
    static function closeAccount(account:Account):String {
        return 'closed-${account.id}';
    }

    static function main() {
        trace(closeAccount(new Account(1)));
        // closeAccount(new Customer(1)); // Compile-time error: Customer should be Account
    }
}
