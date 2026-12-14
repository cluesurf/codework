function sum_all(values::Int...)::Int
    return sum(values; init = 0)
end

println("sum_all(1, 2, 3, 4) -> ", sum_all(1, 2, 3, 4))
println("sum_all() -> ", sum_all())
