extends RefCounted

class CacheNode extends RefCounted:
	var label: String

	func _init(initial_label: String) -> void:
		label = initial_label

static func run() -> Array:
	var strong_node: CacheNode = CacheNode.new("cache")
	var weak_node: WeakRef = weakref(strong_node)
	var while_alive: Variant = weak_node.get_ref()
	strong_node = null
	var after_release: Variant = weak_node.get_ref()
	return [while_alive != null, after_release == null]
