// Every concrete value in CUE doubles as a singleton type accepting only that exact value.
readyTag: "ready"

#AcceptOnlyReady: {
	tag:      readyTag
	accepted: true
}

ok: (#AcceptOnlyReady & {tag: readyTag}).accepted // true
// Passing tag: "pending" fails because "pending" does not unify with singleton "ready".
