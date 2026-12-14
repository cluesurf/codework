Object subclass: BankAccount [
    | owner balance |

    BankAccount class >> owner: aName balance: initialBalance [
        ^self new initOwner: aName balance: initialBalance
    ]

    initOwner: aName balance: initialBalance [
        owner := aName.
        balance := initialBalance.
    ]

    balance [ ^balance ]

    deposit: amount [
        balance := balance + amount.
        ^balance
    ]
]

Eval [
    | alice bob |
    alice := BankAccount owner: 'Alice' balance: 100.
    bob := BankAccount owner: 'Bob' balance: 20.
    Transcript show: (alice deposit: 50) printString; cr.
    Transcript show: bob balance printString; cr.
]
