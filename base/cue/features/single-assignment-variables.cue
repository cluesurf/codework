// Unifying a field with the same value succeeds; unifying with a different value fails.
answer:     42
consistent: answer & 42 // 42

// Attempting to bind answer to a conflicting value yields bottom (_|_):
// invalid: answer & 99
