// Inside double-quoted strings, "" encodes a literal double quote
greeting = "Hello, ""world""" + ascii(10);
hasQuote = grep(greeting, """world""") <> [];
endsWithLF = part(greeting, length(greeting)) == ascii(10);
disp([hasQuote, endsWithLF]); // T  T
