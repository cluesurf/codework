fun inspect (whole as (x, y) : int * int) : int * (int * int) =
  (x + y, whole)

val first = inspect (3, 7)
val second = inspect (0, 5)

val checked = (first = (10, (3, 7))) andalso (second = (5, (0, 5)))
