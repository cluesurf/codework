class Shape extends Object abstract;

function float Area();

function string Summary() {
    return "area=" $ Area();
}

class Rectangle extends Shape;

var float Width, Height;

function float Area() {
    return Width * Height;
}
