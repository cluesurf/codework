@generated function unrolled_sum(values::NTuple{N, Any}) where {N}
    N == 0 && return :(0)
    terms = [:(values[$index]) for index in 1:N]
    return Expr(:call, :+, terms...)
end

println("unrolled_sum((3, 4, 5)) -> ", unrolled_sum((3, 4, 5)))
println("unrolled_sum((10, 20)) -> ", unrolled_sum((10, 20)))
