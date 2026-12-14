// CUE lexes non-ASCII Unicode letters such as Greek π and δ as ordinary identifiers.
#CircleArea: {
	radius: number
	let π = 3.14159
	let δ = radius * radius
	area: π * δ
}

areaTwo: (#CircleArea & {radius: 2}).area // 12.56636
areaOne: (#CircleArea & {radius: 1}).area // 3.14159
