module StringLiterals exposing (endsWithNewline, greeting, greetingLength)


greeting : String
greeting =
    "Hello, \"world\"\n"


greetingLength : Int
greetingLength =
    String.length greeting


endsWithNewline : Bool
endsWithNewline =
    String.endsWith "\n" greeting
