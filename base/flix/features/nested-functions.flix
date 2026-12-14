def hypotenuse(width: Float64, height: Float64): Float64 =
    def square(value: Float64): Float64 = value * value;
    Float64.sqrt(square(width) + square(height))

def main(): Unit \ IO =
    println(hypotenuse(3.0, 4.0));
    println(hypotenuse(5.0, 12.0))
