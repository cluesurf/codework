using OMEinsum

matrix_a = [1 2; 3 4]
matrix_b = [5 6; 7 8]

product = ein"ij,jk->ik"(matrix_a, matrix_b)
trace_value = ein"ii->"(matrix_a)[]

println("product -> ", product)
println("trace -> ", trace_value)
