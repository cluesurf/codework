REBOL [Title: "Infix Application"]

divides: make op! func [a b] [
    0 = (b // a)
]

print 3 divides 12
