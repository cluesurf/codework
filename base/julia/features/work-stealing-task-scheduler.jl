function sum_squares_parallel(limit::Int)::Int
    tasks = [Threads.@spawn index * index for index in 1:limit]
    return sum(fetch, tasks)
end

println("sum_squares_parallel(16) -> ", sum_squares_parallel(16))
println("sum_squares_parallel(4) -> ", sum_squares_parallel(4))
