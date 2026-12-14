greeting = "Hello, \"world\"\n"
ends_with_lf = greeting\sub(-1) == "\n"
has_quote = greeting\find('"', 1, true) ~= nil
print #greeting, ends_with_lf, has_quote
