// Field constraints enforce static integer types and reject mismatched values at evaluation.
#LineTotal: {
	unitPrice: int
	quantity:  int
	total:     int & (unitPrice * quantity)
}

orderTotal: (#LineTotal & {unitPrice: 15, quantity: 3}).total // 45
