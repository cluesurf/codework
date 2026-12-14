datatype point = Point of int * int

val originTarget = Point (3, 4)
val entry = ("Ada", 42)

val Point (x, y) = originTarget
val (name, score) = entry

val checked =
  (x = 3) andalso (y = 4) andalso (name = "Ada") andalso (score = 42)
