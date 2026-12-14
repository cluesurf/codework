// Double quotes inside Power Fx string literals are escaped by doubling ("")
// Char(10) appends a standard line feed character
greeting = "Hello, ""world""" & Char(10);

greetingLength = Len(greeting);                  // 15
containsQuotedWord = """world""" in greeting;    // true
endsWithNewline = Right(greeting, 1) = Char(10); // true
