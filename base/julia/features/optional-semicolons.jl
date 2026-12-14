function sum_pair(first::Int, second::Int)::Int
    left = first + 1
    right = second + 1
    return left + right
end

println("sum_pair(3, 4) -> ", sum_pair(3, 4))
println("sum_pair(0, 0) -> ", sum_pair(0, 0))
