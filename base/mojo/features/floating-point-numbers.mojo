from std.math import isnan


fn circle_area(radius: Float64) -> Float64:
    return 3.141592653589793 * radius * radius


fn main():
    var infinity = Float64(1.0) / Float64(0.0)
    var not_a_number = Float64(0.0) / Float64(0.0)
    print(circle_area(2.5))
    print(infinity)
    print(isnan(not_a_number), not_a_number != not_a_number)
