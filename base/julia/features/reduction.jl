matrix = [1 2 3; 4 5 6]

row_sums = vec(reduce(+, matrix; dims = 2))
total_sum = reduce(+, matrix)

println("row sums -> ", row_sums)
println("total sum -> ", total_sum)
