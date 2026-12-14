Red []

run-ledger: func [ops [block!] /local balance amount] [
    balance: 0
    parse ops [
        any [
            'add set amount integer! (balance: balance + amount)
          | 'subtract set amount integer! (balance: balance - amount)
        ]
    ]
    balance
]

print run-ledger [add 10 subtract 3 add 5]  ; 12
