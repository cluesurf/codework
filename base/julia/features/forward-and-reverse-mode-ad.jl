using ForwardDiff
using Zygote

surface(x, y) = x * y + x * x

dual_output = surface(ForwardDiff.Dual(3.0, 1.0), ForwardDiff.Dual(2.0, 0.0))
jvp_value = ForwardDiff.value(dual_output)
jvp_tangent = ForwardDiff.partials(dual_output, 1)

vjp_value, pullback = Zygote.pullback(surface, 3.0, 2.0)
vjp_gradient = pullback(1.0)

println("forward JVP -> value=$(jvp_value), d_val=$(jvp_tangent)")
println("reverse VJP -> value=$(vjp_value), grad=$(vjp_gradient)")
