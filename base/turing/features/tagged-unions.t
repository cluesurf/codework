type ShapeKind : enum (Circle, Rect)
type Shape :
    union kind : ShapeKind of
        label ShapeKind.Circle :
            radius : real
        label ShapeKind.Rect :
            width, height : real
    end union

function area (s : Shape) : real
    case s.kind of
        label ShapeKind.Circle :
            result 3.141592653589793 * s.radius * s.radius
        label ShapeKind.Rect :
            result s.width * s.height
    end case
end area

var box : Shape
tag box, ShapeKind.Rect
box.width := 4.0
box.height := 5.0
put area (box)
