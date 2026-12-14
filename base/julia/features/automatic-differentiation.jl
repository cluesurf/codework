using ForwardDiff

cubic(x) = x^3 + 2x

derivative_at_three = ForwardDiff.derivative(cubic, 3.0)
println("f'(3.0) -> ", derivative_at_three)
