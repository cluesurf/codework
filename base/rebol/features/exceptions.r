REBOL [Title: "Exceptions"]

parse-positive: func [text /local n] [
    n: to-integer text
    if n <= 0 [do make error! "value must be positive"]
    n
]

safe-parse: func [text] [
    either error? try [result: parse-positive text] [0] [result]
]

print reduce [safe-parse "-4" safe-parse "12"]
