function hypotenuse(width::Float64, height::Float64)::Float64
    function square(value::Float64)::Float64
        return value * value
    end
    return sqrt(square(width) + square(height))
end

println("hypotenuse(3.0, 4.0) -> ", hypotenuse(3.0, 4.0))
println("hypotenuse(5.0, 12.0) -> ", hypotenuse(5.0, 12.0))
