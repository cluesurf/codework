# Quoted string literal with escaped double quotes and a trailing newline
greeting = "Hello, \"world\"$$escape_expand(\n)"

contains(greeting, "Hello,.*world") {
    message($$greeting)
}
