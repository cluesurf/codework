Red []

parse-positive: func [text /local n] [
    n: to-integer text
    if n <= 0 [do make error! "Expected positive integer"]
    n
]

safe-parse: func [text /local res] [
    either error? res: try [parse-positive text] [0] [res]
]

print [safe-parse "-4" safe-parse "12"]  ; 0 12
