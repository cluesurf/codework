REBOL [Title: "Prefix Application"]

compute-scaled: func [a b c] [
    multiply add a b c
]

print compute-scaled 3 4 5
