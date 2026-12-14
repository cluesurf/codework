REBOL [Title: "Pretest Loops"]

halvings: func [n /local steps] [
    steps: 0
    while [n > 1] [
        n: to-integer (n / 2)
        steps: steps + 1
    ]
    steps
]

print reduce [halvings 1 halvings 16]
