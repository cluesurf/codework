struct Point
    x::Int
    y::Int
end

point = Point(3, 4)
(; x, y) = point
(name, score) = ("Ada", 42)

println("x=$x, y=$y")
println("name=$name, score=$score")
