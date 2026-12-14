function sum_positive(items::Vector{Int})::Int
    total = 0
    for item in items
        if item < 0
            continue
        end
        total += item
    end
    return total
end

println(sum_positive([3, -1, 4, -2, 5]))
println(sum_positive([-5, -1]))
