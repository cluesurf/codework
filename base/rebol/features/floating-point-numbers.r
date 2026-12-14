REBOL [Title: "Floating Point Numbers"]

circle-area: func [radius] [
    3.141592653589793 * radius * radius
]

print circle-area 2.5
print error? try [1.0 / 0.0]
print error? try [0.0 / 0.0]
