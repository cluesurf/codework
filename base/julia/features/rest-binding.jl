function split_sequence(values::Vector{Int})
    head, tail... = values
    return (head, tail)
end

println(split_sequence([10, 20, 30, 40]))
println(split_sequence([7]))
