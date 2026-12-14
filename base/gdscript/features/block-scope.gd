extends RefCounted

var total: int = 10

func block_scope_demo() -> Array[int]:
	var inner_total: int = 0
	if true:
		@warning_ignore("shadowed_variable")
		var total: int = 25
		inner_total = total
	return [inner_total, total]
