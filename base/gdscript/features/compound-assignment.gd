extends RefCounted

var call_counter: int = 0

func get_index() -> int:
	call_counter += 1
	return 1

func bump_slot(counts: Array[int], index_provider: Callable) -> void:
	counts[index_provider.call()] += 5

func run() -> Array:
	var counts: Array[int] = [10, 20]
	bump_slot(counts, get_index)
	return [counts, call_counter]
