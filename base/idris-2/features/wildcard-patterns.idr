module WildcardPatterns

middle : (a, b, c) -> b
middle (_, y, _) = y

middleNumber : Int
middleNumber = middle (1, 42, 9)

middleText : String
middleText = middle ("a", "b", "c")
