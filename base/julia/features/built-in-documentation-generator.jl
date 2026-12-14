"""
    add_tax(price::Float64, rate::Float64) -> Float64

Return `price` increased by fractional tax `rate`.
"""
function add_tax(price::Float64, rate::Float64)::Float64
    return price * (1.0 + rate)
end

# Build HTML API docs with Documenter.jl: julia --project=docs docs/make.jl
documentation = string(@doc add_tax)
println("add_tax(100.0, 0.08) -> ", add_tax(100.0, 0.08))
println("docstring contains signature -> ", occursin("add_tax(price::Float64, rate::Float64)", documentation))
