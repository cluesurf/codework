type Color : enum (Red, Blue, Green)
type ColorSet : set of Color

var tags : ColorSet := ColorSet (Color.Red, Color.Blue, Color.Red, Color.Green)
var cardinality : int := 0
for c : Color.Red .. Color.Green
    if c in tags then
        cardinality := cardinality + 1
    end if
end for
put cardinality
