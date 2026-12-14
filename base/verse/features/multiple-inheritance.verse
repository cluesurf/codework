printable := interface:
    PrintLabel() : string

serializable := interface:
    ToBytes() : []int

document := class(printable, serializable):
    PrintLabel<override>() : string =
        "label"

    ToBytes<override>() : []int =
        array{1, 2}

RunDocument() : tuple(string, []int) =
    Doc := document{}
    (Doc.PrintLabel(), Doc.ToBytes())
