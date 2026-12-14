module counter

pub struct SecretCounter {
mut:
	// Private to module counter; external callers cannot read or assign count.
	count int
}

pub fn (mut counter SecretCounter) next() int {
	counter.count++
	return counter.count
}

// From another module:
// mut secret := counter.SecretCounter{}
// println(secret.next()) // 1
// println(secret.next()) // 2
// println(secret.count)  // compile error: field `SecretCounter.count` is not public
