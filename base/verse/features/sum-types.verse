# Workaround: model closed sum types via an abstract base class and subclasses.
shape := class<abstract>:
    Kind() : string

circle := class(shape):
    Radius : float
    Kind<override>() : string = "circle"

rectangle := class(shape):
    Width : float
    Height : float
    Kind<override>() : string = "rectangle"

Area(Value : shape) : float =
    if (C := circle[Value]):
        3.141592653589793 * C.Radius * C.Radius
    else if (R := rectangle[Value]):
        R.Width * R.Height
    else:
        0.0

RunSumTypes() : tuple(float, float) =
    (Area(circle{Radius := 2.0}), Area(rectangle{Width := 3.0, Height := 4.0}))
