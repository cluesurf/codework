REBOL [Title: "Dialect Blocks"]

run-ledger: func [block /local balance amount] [
    balance: 0
    parse block [
        some [
            'add set amount integer! (balance: balance + amount)
            | 'subtract set amount integer! (balance: balance - amount)
        ]
    ]
    balance
]

print run-ledger [add 10 subtract 3 add 5]
