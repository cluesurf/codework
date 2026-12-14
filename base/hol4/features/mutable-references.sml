val total : int ref = ref 10

fun addFive (cell : int ref) : unit =
  cell := !cell + 5

val _ = addFive total
val updated : int = !total
val checked = (updated = 15)
