extends RefCounted

var value: String = "42"

func compute_shadowed() -> int:
	@warning_ignore("shadowed_variable")
	var value: int = int(self.value)
	var parsed: int = value
	if true:
		@warning_ignore("shadowed_variable")
		var value: int = parsed * 2
		return value
	return value
