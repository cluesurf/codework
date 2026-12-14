extends RefCounted

class FormulaValue extends RefCounted:
	var error: Error
	var number: int
	var tag: String

	func _init(code: Error, value: int, label: String = "") -> void:
		error = code
		number = value
		tag = label

static func divide(numerator: int, denominator: int) -> FormulaValue:
	if denominator == 0:
		return FormulaValue.new(ERR_INVALID_PARAMETER, 0, "#DIV/0!")
	@warning_ignore("integer_division")
	return FormulaValue.new(OK, numerator / denominator)

static func add_value(left: FormulaValue, right: int) -> FormulaValue:
	if left.error != OK:
		return left
	return FormulaValue.new(OK, left.number + right)

static func evaluate(divisor: int) -> FormulaValue:
	return add_value(divide(10, divisor), 5)

static func run() -> Array:
	var valid_value := evaluate(5)
	var error_value := evaluate(0)
	return [valid_value.number, error_value.tag]
