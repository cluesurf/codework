fun increment (x : int) : int = x + 1
fun square (x : int) : int = x * x

val squareAfterIncrement = square o increment
val result = squareAfterIncrement 4

val checked = (result = 25)
