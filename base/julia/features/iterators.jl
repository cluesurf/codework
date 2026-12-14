function odd_square_sum(values::Vector{Int})::Int
    odds = Iterators.filter(isodd, values)
    squares = Iterators.map(number -> number * number, odds)
    return sum(squares)
end

println("odd_square_sum -> ", odd_square_sum([1, 2, 3, 4, 5]))
