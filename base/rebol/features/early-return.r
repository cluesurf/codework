REBOL [Title: "Early Return"]

first-even: func [nums] [
    foreach n nums [
        if even? n [return n]
    ]
    -1
]

print first-even [3 7 10 14]
