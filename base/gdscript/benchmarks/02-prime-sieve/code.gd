extends RefCounted

static func sieve_primes(limit: int) -> Array:
	if limit < 2:
		return [0, 0, 0]

	var is_prime := PackedByteArray()
	is_prime.resize(limit + 1)
	is_prime.fill(1)
	is_prime[0] = 0
	is_prime[1] = 0

	var p: int = 2
	while p * p <= limit:
		if is_prime[p] != 0:
			var m: int = p * p
			while m <= limit:
				is_prime[m] = 0
				m += p
		p += 1

	var count: int = 0
	var last_prime: int = 0
	var total: int = 0
	for n in range(2, limit + 1):
		if is_prime[n] != 0:
			count += 1
			last_prime = n
			total += n

	return [count, last_prime, total]
