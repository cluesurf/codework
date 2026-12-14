function sum_large_squares(values::Vector{Int})::Int
    lazy_squares = (number * number for number in values if number > 2)
    return sum(lazy_squares)
end

println("sum_large_squares -> ", sum_large_squares([1, 2, 3, 4, 5]))
