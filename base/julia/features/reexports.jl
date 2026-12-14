module MathInternal
    clamp_range(value::Int, lower::Int, upper::Int)::Int = min(max(value, lower), upper)
end

module Prelude
    using ..MathInternal: clamp_range
    export clamp_range
end

using .Prelude: clamp_range

println("clamp_range(15, 0, 10) -> ", clamp_range(15, 0, 10))
println("clamp_range(-2, 0, 10) -> ", clamp_range(-2, 0, 10))
