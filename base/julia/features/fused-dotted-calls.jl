function apply_fused!(output::Vector{Float64}, input::Vector{Float64})::Vector{Float64}
    output .= sin.(input) .* 2 .+ 1
    return output
end

input = [0.0, 1.5707963, 3.1415926]
output = similar(input)
apply_fused!(output, input)
allocated_bytes = @allocated apply_fused!(output, input)

println("result -> ", round.(output; digits = 6))
println("temporary bytes allocated -> ", allocated_bytes)
