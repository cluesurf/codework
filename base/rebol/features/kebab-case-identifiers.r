REBOL [Title: "Kebab Case Identifiers"]

compute-net-total: func [gross-amount discount-amount] [
    gross-amount - discount-amount
]

print compute-net-total 120 15
