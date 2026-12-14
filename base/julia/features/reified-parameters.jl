function filter_by_type(::Type{T}, items::AbstractVector)::Vector{T} where {T}
    return T[item for item in items if item isa T]
end

mixed = Any[1, "red", 2, "blue"]
println("String -> ", filter_by_type(String, mixed))
println("Int -> ", filter_by_type(Int, mixed))
