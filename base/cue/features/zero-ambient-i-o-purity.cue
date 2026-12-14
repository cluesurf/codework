// Pure CUE modules expose zero clock, filesystem, or environment I/O primitives.
package textutil

import "strings"

#NormalizeName: {
	input:  string
	output: strings.ToLower(strings.TrimSpace(input))
}

normalized: (#NormalizeName & {input: " Ada "}).output // "ada"
