infix fun Int.divides(dividend: Int): Boolean = dividend % this == 0

val twelveByThree = 3 divides 12
val twelveByFive = 5 divides 12

println(twelveByThree)
println(twelveByFive)
