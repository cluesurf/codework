// Run `cue vet -c` to enforce concreteness, closed schemas, and static constraint checks.
#Config: {
	flag:    bool
	enabled: flag
}

// Simplify redundant comparisons (`flag == true` -> `flag`) and keep definitions closed.
app: #Config & {
	flag: true
}
