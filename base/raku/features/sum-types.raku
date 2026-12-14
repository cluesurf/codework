role Shape {}

class Circle does Shape {
    has Real:D $.radius is required;
}

class Rectangle does Shape {
    has Real:D $.width  is required;
    has Real:D $.height is required;
}

multi sub area(Circle $shape --> Num) {
    (pi * $shape.radius ** 2).Num
}

multi sub area(Rectangle $shape --> Num) {
    ($shape.width * $shape.height).Num
}

say area(Circle.new(radius => 2.0)).fmt('%.5f');
say area(Rectangle.new(width => 3.0, height => 4.0)).fmt('%.1f');
