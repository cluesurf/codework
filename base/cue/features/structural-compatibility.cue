// Open struct constraints match any value providing the required fields regardless of origin.
_Labeled: {
	label: string
}

#Product: {
	label: string
	price: int
}

#PrintLabel: {
	item: _Labeled
	text: "Label is \(item.label)"
}

tea:   #Product & {label: "Tea", price: 5}
shown: (#PrintLabel & {item: tea}).text // "Label is Tea"
