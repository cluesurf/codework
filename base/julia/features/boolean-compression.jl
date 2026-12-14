function compress(mask::AbstractVector{Bool}, values::Vector{Int})::Vector{Int}
    return values[mask]
end

println(compress(Bool[1, 0, 1, 0, 1], [10, 20, 30, 40, 50]))
println(compress(Bool[0, 0, 0], [1, 2, 3]))
