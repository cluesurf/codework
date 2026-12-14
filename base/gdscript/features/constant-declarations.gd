extends RefCounted

const MAX_RETRIES: int = 3

static func total_attempts(extra: int) -> int:
	return MAX_RETRIES + extra

static func run() -> int:
	return total_attempts(2)
