from std.utils import Variant


@fieldwise_init
struct Circle(Copyable, Movable):
    var radius: Float64


@fieldwise_init
struct Rectangle(Copyable, Movable):
    var width: Float64
    var height: Float64


comptime Shape = Variant[Circle, Rectangle]


fn area(shape: Shape) -> Float64:
    if shape.isa[Circle]():
        var circle = shape[Circle]
        return 3.141592653589793 * circle.radius * circle.radius
    var rect = shape[Rectangle]
    return rect.width * rect.height


fn main():
    print(area(Shape(Circle(2.0))))
    print(area(Shape(Rectangle(3.0, 4.0))))
