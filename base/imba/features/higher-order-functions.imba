def applyTwice fn, value
	fn(fn(value))

console.log(applyTwice(do(x) x + 3, 4))
