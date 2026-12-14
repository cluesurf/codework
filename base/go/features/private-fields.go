package counter

// SecretCounter encapsulates an unexported count field visible only in package counter.
type SecretCounter struct {
	count int
}

// NewSecretCounter constructs a zero-initialized SecretCounter.
func NewSecretCounter() *SecretCounter {
	return &SecretCounter{}
}

// Next increments the private count field and returns the new value.
// External packages can call Next() while direct access to count fails to compile.
func (c *SecretCounter) Next() int {
	c.count++
	return c.count
}
