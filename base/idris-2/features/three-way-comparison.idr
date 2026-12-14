module ThreeWayComparison

orderingCode : Ordering -> Int
orderingCode LT = -1
orderingCode EQ = 0
orderingCode GT = 1

lessResult : Int
lessResult = orderingCode (compare (the Int 3) 7)

equalResult : Int
equalResult = orderingCode (compare (the Int 5) 5)

greaterResult : Int
greaterResult = orderingCode (compare (the Int 9) 2)
