// CUE definitions (#Point2D) are closed by default and reject any unexpected extra field.
#Point2D: {
	x: int
	y: int
}

#SumPoint: {
	point: #Point2D
	total: point.x + point.y
}

validSum: (#SumPoint & {point: {x: 3, y: 4}}).total // 7
// Unifying #Point2D with {x: 3, y: 4, z: 5} fails with: field not allowed: z
