module StaticTyping exposing (lineTotal, sample)


lineTotal : Int -> Int -> Int
lineTotal unitPrice quantity =
    unitPrice * quantity


sample : Int
sample =
    lineTotal 15 3


-- Passing mismatched types such as `lineTotal "15" 3` fails at compile time.
