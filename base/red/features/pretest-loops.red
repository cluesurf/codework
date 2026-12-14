Red []

halvings: func [n /local steps] [
    steps: 0
    while [n > 1] [
        n: n / 2
        steps: steps + 1
    ]
    steps
]

print [halvings 1 halvings 16]  ; 0 4
