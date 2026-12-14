using Symbolics

@variables x
derivative_x = Differential(x)

polynomial = x^3 + 2 * x^2 - 5 * x + 1
polynomial_slope = simplify(expand_derivatives(derivative_x(polynomial)))
product_slope = simplify(expand_derivatives(derivative_x(sin(x) * x)))

println("d/dx polynomial -> ", polynomial_slope)
println("d/dx (sin(x) * x) -> ", product_slope)
