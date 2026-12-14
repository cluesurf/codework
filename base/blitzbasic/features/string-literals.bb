; Build string with embedded quotes and line feed
Local greeting$ = "Hello, " + Chr$(34) + "world" + Chr$(34) + Chr$(10)
Local endsWithLF% = (Right$(greeting$, 1) = Chr$(10))
Print Len(greeting$)
Print endsWithLF%
