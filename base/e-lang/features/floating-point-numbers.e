def circleArea(radius :float64) :float64 {
    return 3.141592653589793 * radius * radius
}

def inf := 1.0 / 0.0
def nan := 0.0 / 0.0
println(circleArea(2.5))
println([inf, nan, nan != nan])
