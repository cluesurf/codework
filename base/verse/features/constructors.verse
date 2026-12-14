rectangle := class:
    Width : int
    Height : int
    Area : int

MakeRectangle<constructor>(InWidth : int, InHeight : int) := rectangle:
    Width := InWidth
    Height := InHeight
    Area := InWidth * InHeight

ValidatedRectangle(InWidth : int, InHeight : int)<decides><transacts> : rectangle =
    InWidth > 0
    InHeight > 0
    MakeRectangle(InWidth, InHeight)

RunConstructors() : tuple(int, logic) =
    ValidArea := if (Rect := ValidatedRectangle[3, 6]) then Rect.Area else -1
    Rejected := if (ValidatedRectangle[-1, 4]) then false else true
    (ValidArea, Rejected)
