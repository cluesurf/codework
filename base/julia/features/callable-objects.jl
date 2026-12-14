struct LinearScale
    factor::Int
    offset::Int
end

function (scale::LinearScale)(input::Int)::Int
    return scale.factor * input + scale.offset
end

scale = LinearScale(3, 2)
println("scale(5) -> ", scale(5))
println("scale(0) -> ", scale(0))
