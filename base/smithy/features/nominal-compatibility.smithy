$version: "2.0"

namespace example.bank

structure Account {
    @required
    id: Integer
}

structure Customer {
    @required
    id: Integer
}

operation CloseAccount {
    input := {
        // Nominally bound to Account, rejecting Customer
        @required
        account: Account
    }
}
