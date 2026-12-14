function positive_ratio(numerator::Real, denominator::Real)::Float64
    @assert denominator > 0 "denominator must be positive"
    return numerator / denominator
end

println("positive_ratio(10, 2) -> ", positive_ratio(10, 2))

try
    positive_ratio(10, 0)
catch error
    println("assertion triggered -> ", typeof(error))
end
