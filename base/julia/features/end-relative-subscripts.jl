function last_two(values::Vector{Int})::Tuple{Int, Int}
    return (values[end], values[end - 1])
end

println(last_two([10, 20, 30, 40, 50]))
