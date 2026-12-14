struct Account {
    public int id;
}

struct Customer {
    public int id;
}

string close_account (Account account) {
    return @"closed-$(account.id)";
}

void main () {
    var account = Account () { id = 1 };
    var customer = Customer () { id = 1 };
    print ("%s\n", close_account (account));
    // close_account (customer); // compile error: cannot convert Customer to Account
    assert (customer.id == 1);
}
