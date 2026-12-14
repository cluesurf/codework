fun applyTwice (transform : int -> int) (value : int) : int =
  transform (transform value)

val added = applyTwice (fn x => x + 3) 4
val doubled = applyTwice (fn x => x * 2) 3

val checked = (added = 10) andalso (doubled = 12)
