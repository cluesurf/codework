REBOL [Title: "Null Literal"]

display-name: func [nickname] [
    either none? nickname ["guest"] [nickname]
]

nickname: none
print display-name nickname
