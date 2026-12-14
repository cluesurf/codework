|| String literals are [char] values supporting standard escape sequences
greeting :: [char]
greeting = "Hello, \"world\"\n"

ends_with_newline :: bool
ends_with_newline = last greeting = '\n'

char_count :: num
char_count = #greeting
