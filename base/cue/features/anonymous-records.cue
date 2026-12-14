// Inline struct literals are typed structurally without declaring a named schema first.
#FormatSummary: {
	entry: {
		name:  string
		score: int
	}
	summary: "\(entry.name): \(entry.score)"
}

result: (#FormatSummary & {entry: {name: "Ada", score: 95}}).summary // "Ada: 95"
