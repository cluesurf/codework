function first_or_default(items::AbstractVector{T}, fallback::T)::T where {T}
    return isempty(items) ? fallback : first(items)
end

println(first_or_default([10, 20], 0))
println(first_or_default(String[], "none"))
