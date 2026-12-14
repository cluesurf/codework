flat = [1, 2, 3, 4, 5, 6]
matrix_two_by_three = reshape(flat, 2, 3)
matrix_three_by_two = reshape(flat, 3, 2)

println("2x3 -> ", matrix_two_by_three)
println("3x2 -> ", matrix_three_by_two)
