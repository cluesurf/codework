circle_area(radius::Float64)::Float64 = 3.141592653589793 * radius * radius

infinity_value = 1.0 / 0.0
nan_value = 0.0 / 0.0

println("circle_area(2.5) -> ", circle_area(2.5))
println("1.0 / 0.0 -> ", infinity_value)
println("isnan(0.0 / 0.0) -> ", isnan(nan_value), ", nan == nan -> ", nan_value == nan_value)
