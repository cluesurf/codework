[indent=4]

class abstract Shape : Object
    def abstract area () : double
    def summary () : string
        return "area=%.1f".printf (area ())

class Rectangle : Shape
    _width : double
    _height : double
    construct (width : double, height : double)
        _width = width
        _height = height
    def override area () : double
        return _width * _height

init
    shape : Shape = new Rectangle (4.0, 5.0)
    print ("%s", shape.summary ())
