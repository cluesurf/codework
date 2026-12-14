REBOL [Title: "Anonymous Functions"]

make-adder: func [step] [
    func [x] compose [x + (step)]
]

add-five: make-adder 5
print add-five 7
