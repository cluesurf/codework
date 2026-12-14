module Stats
    export minimum_value, maximum_value, absolute_value

    minimum_value(first::Int, second::Int)::Int = min(first, second)
    maximum_value(first::Int, second::Int)::Int = max(first, second)
    absolute_value(value::Int)::Int = abs(value)
end

using .Stats: minimum_value, maximum_value

println("minimum_value(3, 7) -> ", minimum_value(3, 7))
println("maximum_value(3, 7) -> ", maximum_value(3, 7))
println("absolute_value imported -> ", isdefined(@__MODULE__, :absolute_value))
