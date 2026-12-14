extends RefCounted

class ItemNode extends RefCounted:
	var value: int

	func _init(initial_value: int) -> void:
		value = initial_value

static func run() -> Array[bool]:
	var first := ItemNode.new(1)
	var second := ItemNode.new(1)
	var same := first
	var same_value: bool = first.value == second.value
	var alias_identity: bool = is_same(first, same)
	var distinct_identity: bool = is_same(first, second)
	return [same_value, alias_identity, distinct_identity]
