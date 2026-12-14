// Unifying open structural constraints with & requires every member from both schemas.
_Named: {
	name: string
}

_Aged: {
	age: int
}

#Badge: {
	person: _Named & _Aged
	label:  "\(person.name) (\(person.age))"
}

adaBadge: (#Badge & {person: {name: "Ada", age: 36}}).label // "Ada (36)"
// Omitting age (e.g. {name: "Ada"}) fails concreteness because person.age is required.
