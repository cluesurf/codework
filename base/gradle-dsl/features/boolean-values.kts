val isReady = true
val hasError = false

val canStart = isReady && !hasError
val blocked = !isReady || hasError
val compared = false || (3 > 5)
// if (1) { } // compile-time error: Int cannot be used where Boolean is required

println("canStart=$canStart, blocked=$blocked, compared=$compared")
println(isReady::class.simpleName)
