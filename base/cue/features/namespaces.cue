// Nested struct namespaces qualify identically named definitions without ambiguity.
import "strings"

csv: {
	#Format: {
		items: [...string]
		out:   strings.Join(items, ",")
	}
}

tsv: {
	#Format: {
		items: [...string]
		out:   strings.Join(items, "\t")
	}
}

csvLine: (csv.#Format & {items: ["a", "b"]}).out // "a,b"
tsvLine: (tsv.#Format & {items: ["a", "b"]}).out // "a\tb"
