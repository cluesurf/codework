Red []

add-one: func [x] [x + 1]
square: func [x] [x * x]
ops: reduce [:add-one :square]

value: 3
foreach fn ops [
    value: fn value
]

print value  ; 16
