using SumTypes

@sum_type Shape begin
    Circle(radius::Float64)
    Rectangle(width::Float64, height::Float64)
end

function area(shape::Shape)::Float64
    return @cases shape begin
        Circle(radius) => pi * radius * radius
        Rectangle(width, height) => width * height
    end
end

println("Circle(2.0) -> ", round(area(Circle(2.0)); digits = 5))
println("Rectangle(3.0, 4.0) -> ", area(Rectangle(3.0, 4.0)))
