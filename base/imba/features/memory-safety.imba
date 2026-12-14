def sumView view
	let total = 0
	for n of view
		total += n
	total

const values = [10, 20, 30]
const before = sumView(values.slice(0))
values.push(40)
console.log(before, sumView(values))
