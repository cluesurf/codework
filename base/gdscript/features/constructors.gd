extends RefCounted

class Rectangle extends RefCounted:
	var width: int
	var height: int
	var area: int

	func _init(initial_width: int, initial_height: int) -> void:
		assert(initial_width > 0 and initial_height > 0, "dimensions must be positive")
		width = initial_width
		height = initial_height
		area = initial_width * initial_height

static func run() -> Array[int]:
	var rectangle := Rectangle.new(3, 6)
	return [rectangle.width, rectangle.height, rectangle.area]
