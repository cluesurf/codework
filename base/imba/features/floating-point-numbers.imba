def circleArea radius
	3.141592653589793 * radius * radius

const inf = 1.0 / 0.0
const nan = 0.0 / 0.0
console.log(circleArea(2.5), inf === Infinity, nan !== nan)
