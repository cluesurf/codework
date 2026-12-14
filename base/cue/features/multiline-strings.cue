// Triple-quoted strings span multiple lines directly while preserving embedded line breaks.
import "strings"

address: """
	Line 1
	Line 2
	"""

lines:     strings.Split(address, "\n")
lineCount: len(lines) // 2
