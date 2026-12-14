const items = [3, -1, 4, -2, 5]
let total = 0

for item of items
	continue if item < 0
	total += item

console.log(total)
