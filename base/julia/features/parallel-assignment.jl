function swap(first::Int, second::Int)::Tuple{Int, Int}
    first, second = second, first
    return (first, second)
end

println("swap(1, 2) -> ", swap(1, 2))
