extends RefCounted

const ONE_MILLION: int = 1_000_000

static func matches_plain_literal() -> bool:
	return ONE_MILLION == 1000000

static func run() -> Array:
	return [ONE_MILLION, matches_plain_literal()]
