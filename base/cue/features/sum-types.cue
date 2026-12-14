// Tagged struct disjunctions express algebraic sum types with variant-specific fields.
#Circle: {
	kind:   "circle"
	radius: number
	area:   3.141592653589793 * radius * radius
}

#Rectangle: {
	kind:   "rectangle"
	width:  number
	height: number
	area:   width * height
}

#Shape: #Circle | #Rectangle

circleArea: (#Shape & {kind: "circle", radius: 2.0}).area               // 12.566370614359172
rectArea:   (#Shape & {kind: "rectangle", width: 3.0, height: 4.0}).area // 12.0
