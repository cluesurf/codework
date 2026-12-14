// The wildcard _ discards ignored tuple positions and unused comprehension indices.
#SecondValue: {
	pair:  [_, _]
	value: pair[1]
}

numberValue: (#SecondValue & {pair: [10, 42]}).value        // 42
stringValue: (#SecondValue & {pair: ["skip", "keep"]}).value // "keep"

// Discard the list index cleanly inside a comprehension.
copied: [for _, item in [10, 42] {item}]
