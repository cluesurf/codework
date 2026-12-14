-- Double-quoted Text literals interpret standard backslash escape sequences.
let greeting
    : Text
    = "Hello, \"world\"\n"

let escaped = Text/show greeting

let _ = assert : greeting === "Hello, \"world\"\n"

in  { greeting, escaped }
