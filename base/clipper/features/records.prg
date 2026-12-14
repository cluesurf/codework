#xtranslate <o>:title => <o>\[ 1 \]
#xtranslate <o>:pages => <o>\[ 2 \]

FUNCTION BookSummary( aBook )
   RETURN aBook:title + " (" + LTrim( Str( aBook:pages ) ) + " pages)"

PROCEDURE Main()
   LOCAL aBook := { "SICP", 657 }
   ? BookSummary( aBook ) // "SICP (657 pages)"
   RETURN
