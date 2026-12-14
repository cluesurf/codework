using BenchmarkTools

sum_hundred()::Int = sum(1:100)

trial = @benchmark sum_hundred()
println("median ns -> ", median(trial).time, ", allocations -> ", minimum(trial).allocs)
