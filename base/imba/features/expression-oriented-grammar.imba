def parityLabel n
	const label = if n % 2 == 0
		"even"
	else
		"odd"
	label

console.log(parityLabel(4), parityLabel(7))
