// Floating-point constraints check numeric expressions while division by zero yields bottom _|_.
#CircleArea: {
	radius: float
	area:   3.141592653589793 * radius * radius
}

sampleArea: (#CircleArea & {radius: 2.5}).area // 19.634954084936208

// CUE uses exact decimals rather than IEEE Infinity/NaN; 1.0 / 0.0 and 0.0 / 0.0 yield _|_.
#DivByZero: 1.0 / 0.0
#ZeroOverZero: 0.0 / 0.0
