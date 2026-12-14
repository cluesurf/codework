fun repeatTimes(count: Int, action: (Int) -> Int): List<Int> =
    List(count) { index -> action(index) }

val indices = repeatTimes(3) { index -> index }
val doubled = repeatTimes(3) { index -> index * 2 }
val empty = repeatTimes(0) { index -> index }

println(indices)
println(doubled)
println(empty)
