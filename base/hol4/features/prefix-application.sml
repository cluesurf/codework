fun computeScaled (a : int, b : int, c : int) : int =
  op * (op + (a, b), c)

val first = computeScaled (3, 4, 5)
val second = computeScaled (2, 6, 3)

val checked = (first = 35) andalso (second = 24)
