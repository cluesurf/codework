REBOL [Title: "Higher Order Functions"]

apply-twice: func [fn value] [
    fn fn value
]

print apply-twice func [x] [x + 3] 4
