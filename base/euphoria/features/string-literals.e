sequence greeting = "Hello, \"world\"\n"

printf(1, "Length=%d EndsWithLF=%d\n", {
    length(greeting),
    greeting[$] = '\n'
})
puts(1, greeting)
