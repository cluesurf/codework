cube = reshape(collect(1:12), 2, 3, 2)
permuted = permutedims(cube, (2, 1, 3))

matrix = [1 2 3; 4 5 6]
transposed = permutedims(matrix, (2, 1))

println("permuted shape -> ", size(permuted))
println("matches element -> ", permuted[2, 1, 2] == cube[1, 2, 2])
println("2D permuted -> ", transposed)
