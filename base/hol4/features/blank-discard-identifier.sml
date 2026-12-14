fun secondValue (_, second) = second

val numeric = secondValue (10, 42)
val textual = secondValue ("skip", "keep")

val checked = (numeric = 42) andalso (textual = "keep")
