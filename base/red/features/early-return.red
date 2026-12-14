Red []

first-even: func [nums] [
    foreach n nums [
        if even? n [return n]
    ]
    -1
]

print [first-even [3 7 8 10] first-even [1 3 5]]  ; 8 -1
