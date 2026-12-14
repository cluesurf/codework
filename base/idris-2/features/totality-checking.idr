module TotalityChecking

total
listLength : List a -> Nat
listLength [] = 0
listLength (_ :: xs) = S (listLength xs)

threeItems : Nat
threeItems = listLength [1, 2, 3]
