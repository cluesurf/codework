func swapAndScale(_ left: inout Int, _ right: inout Int, factor: Int) {
    let previousLeft = left
    left = right * factor
    right = previousLeft * factor
}

var a = 2
var b = 5
swapAndScale(&a, &b, factor: 10)
// swapAndScale(&a, &a, factor: 10) fails compile-time exclusivity checking.
print(a, b)
