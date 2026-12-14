/* REXX escapes quotes by doubling them and appends '0A'x for a line feed */
greeting = "Hello, ""world""" || '0A'x

say length(greeting)
say left(greeting, length(greeting) - 1)
say c2x(right(greeting, 1))
exit 0
