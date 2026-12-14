// Definitions and conditional guards group fields inside explicit curly-brace blocks.
#Clamp: {
	value:  int
	low:    int
	high:   int
	result: int
	if value < low {
		result: low
	}
	if value > high {
		result: high
	}
	if value >= low && value <= high {
		result: value
	}
}

highClamped: (#Clamp & {value: 15, low: 0, high: 10}).result // 10
lowClamped:  (#Clamp & {value: -3, low: 0, high: 10}).result // 0
inRange:     (#Clamp & {value: 7, low: 0, high: 10}).result  // 7
