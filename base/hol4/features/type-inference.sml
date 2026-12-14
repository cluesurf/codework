val numbers = [1, 2, 3]
val doubled = List.map (fn n => n * 2) numbers
val total = List.foldl op + 0 doubled

val checked = (doubled = [2, 4, 6]) andalso (total = 12)
