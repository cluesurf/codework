extends RefCounted

static func inspect_primes() -> Array[int]:
	var primes: Array[int] = [2, 3, 5, 7, 11]
	return [primes.size(), primes[0], primes[-1]]

static func run() -> Array[int]:
	return inspect_primes()
