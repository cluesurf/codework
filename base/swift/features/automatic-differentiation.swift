import _Differentiation

@differentiable(reverse)
func cubic(_ x: Double) -> Double {
    x * x * x + 2.0 * x
}

let slope = gradient(at: 3.0, of: cubic)
print(slope)
