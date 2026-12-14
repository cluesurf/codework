fun middle (_, y, _) = y

val middleInt = middle (1, 42, 9)
val middleText = middle ("a", "b", "c")

val checked = (middleInt = 42) andalso (middleText = "b")
