function every_second(numbers::Vector{Int})::Vector{Int}
    return numbers[2:2:7]
end

println(every_second([0, 1, 2, 3, 4, 5, 6, 7]))
