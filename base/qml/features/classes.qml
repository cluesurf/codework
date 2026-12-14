import QtQuick

Item {
    component BankAccount: QtObject {
        required property string owner
        property real balance: 0
        function deposit(amount: real): real {
            balance += amount
            return balance
        }
    }

    BankAccount { id: alice; owner: "Alice"; balance: 100 }
    BankAccount { id: bob; owner: "Bob"; balance: 100 }

    Component.onCompleted: {
        alice.deposit(50)
        console.log(alice.balance, bob.balance) // 150 100
    }
}
