from std.math import sqrt


fn hypotenuse(width: Float64, height: Float64) -> Float64:
    fn square(value: Float64) -> Float64:
        return value * value

    return sqrt(square(width) + square(height))


fn main():
    print(hypotenuse(3.0, 4.0))
    print(hypotenuse(5.0, 12.0))
