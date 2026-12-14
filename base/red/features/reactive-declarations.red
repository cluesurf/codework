Red []

order: make reactor! [
    price: 10
    quantity: 3
    total: is [price * quantity]
]

print order/total  ; 30
order/quantity: 5
print order/total  ; 50
