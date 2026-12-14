using OffsetArrays

temperatures = OffsetArray([-10, -5, 0, 5, 10], -2:2)

function sum_extremes(values::OffsetVector{Int})::Int
    return values[-2] + values[2]
end

println("temperatures[-2] -> ", temperatures[-2])
println("sum_extremes -> ", sum_extremes(temperatures))
