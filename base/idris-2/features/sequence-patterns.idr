module SequencePatterns

endsSum : List Int -> Int
endsSum [] = 0
endsSum [only] = only
endsSum (first :: rest) =
  case Lin <>< rest of
    _ :< last => first + last
    Lin => first

fourItems : Int
fourItems = endsSum [10, 20, 30, 5]

singleItem : Int
singleItem = endsSum [9]

emptyItems : Int
emptyItems = endsSum []
