const Point2D = Tuple{Float64, Float64}

function manhattan(point::Point2D)::Float64
    return abs(point[1]) + abs(point[2])
end

println("alias exact match -> ", Point2D === Tuple{Float64, Float64})
println("manhattan((3.0, 4.0)) -> ", manhattan((3.0, 4.0)))
