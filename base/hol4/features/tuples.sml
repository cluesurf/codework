val entry : string * int = ("Ada", 1843)

val first : string = #1 entry
val second : int = #2 entry
val (name, year) = entry

val checked = (first = "Ada") andalso (second = 1843) andalso (name = first) andalso (year = second)
