function circle_area(radius::Real)::Float64
    π = 3.14159
    δ = radius * radius
    return π * δ
end

println("circle_area(2) -> ", circle_area(2))
println("circle_area(1) -> ", circle_area(1))
