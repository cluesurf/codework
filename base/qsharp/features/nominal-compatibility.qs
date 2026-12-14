namespace Example {
    struct Account {
        Id : Int,
    }

    struct Customer {
        Id : Int,
    }

    function CloseAccount(account : Account) : String {
        return $"closed-{account.Id}";
    }

    @EntryPoint()
    function Main() : String {
        let account = new Account { Id = 1 };
        let customer = new Customer { Id = 1 };
        let _ = customer;
        // CloseAccount(customer); // compile error: expected Account, found Customer
        return CloseAccount(account);
    }
}
