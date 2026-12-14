read_at(numbers::Vector{Int}, index::Int)::Int = numbers[index]

sample = [10, 20, 30]
println("read_at(sample, 3) -> ", read_at(sample, 3))

try
    read_at(sample, 5)
catch error
    println("out of bounds -> ", typeof(error))
end
