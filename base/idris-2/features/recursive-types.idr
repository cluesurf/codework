module RecursiveTypes

data IntList
  = Empty
  | Cons Int IntList

sumList : IntList -> Int
sumList Empty = 0
sumList (Cons head tail) = head + sumList tail

sampleSum : Int
sampleSum = sumList (Cons 1 (Cons 2 (Cons 3 Empty)))

emptySum : Int
emptySum = sumList Empty
