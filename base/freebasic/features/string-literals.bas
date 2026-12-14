Dim As String greeting = !"Hello, \"world\"\n"
Dim As Boolean hasQuote = InStr(greeting, """world""") > 0
Dim As Boolean endsWithLf = Right(greeting, 1) = Chr(10)
Print hasQuote, endsWithLf, Len(greeting)
