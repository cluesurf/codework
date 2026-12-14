module MultilineStrings exposing (address, lineCount)


address : String
address =
    """Line 1
Line 2"""


lineCount : Int
lineCount =
    address
        |> String.lines
        |> List.length
