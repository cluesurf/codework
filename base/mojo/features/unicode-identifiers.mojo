fn circle_area(radius: Float64) -> Float64:
    var π: Float64 = 3.14159
    var δ = radius * radius
    return π * δ


fn main():
    print(circle_area(2.0))
    print(circle_area(1.0))
