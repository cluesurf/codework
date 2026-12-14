// Multi-line lists and structs accept trailing commas without creating empty elements.
colors: [
	"red",
	"green",
	"blue",
]

#JoinTwo: {
	first:  string,
	second: string,
	joined: "\(first)-\(second)",
}

colorCount: len(colors) // 3
combined: (#JoinTwo & {
	first:  "red",
	second: "blue",
}).joined // "red-blue"
