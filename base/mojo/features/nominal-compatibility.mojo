@fieldwise_init
struct Account(Copyable, Movable):
    var id: Int


@fieldwise_init
struct Customer(Copyable, Movable):
    var id: Int


fn close_account(account: Account) -> String:
    return t"closed-{account.id}"


fn main():
    print(close_account(Account(1)))
    # close_account(Customer(1)) fails at compile time despite matching fields.
