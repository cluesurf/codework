def steppedRange start, stop, step
	const values = []
	let current = start
	while current <= stop
		values.push(current)
		current += step
	values

let total = 0
for n of steppedRange(2, 10, 2)
	total += n
console.log(total)
