Red []

apply-twice: func [fn [any-function!] value] [
    fn fn value
]

print apply-twice func [x] [x + 3] 4  ; 10
