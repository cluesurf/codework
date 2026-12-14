$version: "2.0"

namespace example.text

// Closing """ strips shared leading whitespace, keeping 2-space indent on second
structure Verse {
    poem: String = """
        first
          second
        """
}
