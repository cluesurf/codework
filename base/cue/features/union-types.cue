// Disjunctions narrow an untagged int | string union into distinct typed branches.
#FormatId: {
	id:   int
	text: "#\(id)"
} | {
	id:   string
	text: "@\(id)"
}

numericId: (#FormatId & {id: 42}).text    // "#42"
stringId:  (#FormatId & {id: "ada"}).text // "@ada"
