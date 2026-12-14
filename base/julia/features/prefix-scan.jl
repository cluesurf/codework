cumulative_sum = accumulate(+, [3, 1, 4, 1, 5])
cumulative_product = accumulate(*, [1, 2, 3, 4])

println("scan (+) -> ", cumulative_sum)
println("scan (*) -> ", cumulative_product)
