import System.Globalization

abstract class Shape:
    abstract def area() as double

    def summary() as string:
        formatted = area().ToString("0.0", CultureInfo.InvariantCulture)
        return "area=$(formatted)"

class Rectangle(Shape):
    private final _width as double
    private final _height as double

    def constructor(width as double, height as double):
        _width = width
        _height = height

    override def area() as double:
        return _width * _height

rectangle = Rectangle(4.0, 5.0)
print(rectangle.summary())  # area=20.0
# Shape()  # compile error: cannot instantiate abstract class Shape
