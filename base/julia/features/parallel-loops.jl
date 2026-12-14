function parallel_square(values::Vector{Int})::Vector{Int}
    output = similar(values)
    Threads.@threads for index in eachindex(values, output)
        output[index] = values[index]^2
    end
    return output
end

println(parallel_square([1, 2, 3, 4, 5, 6]))
println(parallel_square(Int[]))
