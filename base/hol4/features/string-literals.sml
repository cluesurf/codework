val greeting : string = "Hello, \"world\"\n"
val charCount : int = String.size greeting
val lastChar : char = String.sub (greeting, charCount - 1)

val hasExpectedLength = (charCount = 15)
val endsWithLineFeed = (lastChar = #"\n")
val checked = hasExpectedLength andalso endsWithLineFeed
