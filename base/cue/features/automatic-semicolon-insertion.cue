// CUE automatically inserts commas at newlines after literals, identifiers, and closing delimiters.
#FormatTotal: {
	price: int
	tax:   int
	total: price + tax
}

firstTotal:  (#FormatTotal & {price: 100, tax: 8}).total // 108
secondTotal: (#FormatTotal & {price: 25, tax: 0}).total  // 25
