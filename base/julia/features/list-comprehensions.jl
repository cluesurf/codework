function even_squares(values::AbstractRange{Int})::Vector{Int}
    return [number * number for number in values if iseven(number)]
end

println(even_squares(1:10))
