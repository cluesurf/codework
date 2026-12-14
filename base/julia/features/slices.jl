elements = [10, 20, 30, 40, 50]
middle_slice = @view elements[2:4]

println("slice -> ", collect(middle_slice))
println("sum -> ", sum(middle_slice))
println("zero-copy view -> ", middle_slice isa SubArray)
