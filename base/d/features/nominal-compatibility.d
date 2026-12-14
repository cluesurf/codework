import std.conv : text;
import std.stdio : writeln;

struct Account {
    int id;
}

struct Customer {
    int id;
}

string closeAccount(Account account) {
    return text("closed-", account.id);
}

void main() {
    writeln(closeAccount(Account(1)));
    // closeAccount(Customer(1)); // compile error: not callable with Customer
}
