function first_even(numbers::Vector{Int})::Int
    for number in numbers
        if iseven(number)
            return number
        end
    end
    return -1
end

println(first_even([1, 3, 8, 10]))
println(first_even([1, 3, 5]))
