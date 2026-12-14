REBOL [Title: "Line Comments"]

; Double the supplied integer value
double-value: func [n] [
    n * 2 ; multiply input by 2
]

print double-value 21
