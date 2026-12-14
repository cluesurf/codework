greeting <- "Hello, \"world\"\n"

nchar(greeting)
substr(greeting, nchar(greeting), nchar(greeting)) == "\n"
