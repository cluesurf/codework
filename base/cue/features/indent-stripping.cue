// The closing triple-quote indentation strips shared leading whitespace from every interior line.
import "strings"

poem: """
	first
	  second
	"""

poemLines:   strings.Split(poem, "\n")        // ["first", "  second"]
startsClean: strings.HasPrefix(poem, "first") // true
