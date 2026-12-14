// CUE provides a dedicated null literal distinct from empty strings and zero.
nickname: null

#DisplayName: {
	input: string | null
	name:  string
	if input == null {
		name: "guest"
	}
	if input != null {
		name: input
	}
}

guestName: (#DisplayName & {input: nickname}).name // "guest"
adaName:   (#DisplayName & {input: "Ada"}).name    // "Ada"
