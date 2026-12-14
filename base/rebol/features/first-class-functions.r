REBOL [Title: "First Class Functions"]

add-one: func [x] [x + 1]
square: func [x] [x * x]
ops: reduce [:add-one :square]

value: 3
foreach op ops [
    value: op value
]
print value
