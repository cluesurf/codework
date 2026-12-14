extends RefCounted

static func middle(triple: Array) -> Variant:
	match triple:
		[_, var y, _]:
			return y
		_:
			return null

static func run() -> Array:
	return [middle([1, 42, 9]), middle(["a", "b", "c"])]
