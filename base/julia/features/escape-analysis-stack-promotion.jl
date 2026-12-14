mutable struct PairBox
    left::Int
    right::Int
end

function sum_pair(first::Int, second::Int)::Int
    pair = PairBox(first, second)
    return pair.left + pair.right
end

function escape_pair(first::Int, second::Int)::PairBox
    return PairBox(first, second)
end

sum_pair(4, 6)
allocated_bytes = @allocated sum_pair(4, 6)
escaped = escape_pair(4, 6)

println("sum_pair(4, 6) -> ", sum_pair(4, 6), " (allocated bytes: ", allocated_bytes, ")")
println("escape_pair(4, 6) -> ", escaped)
