// Run with: typst compile --root . permission-sandboxing.typ
// Typst allows reading files inside `--root` and provides zero network APIs.
#let settings = json("./config.json")

#assert(type(settings) == dictionary)
// Attempting to read outside `--root` (e.g. `../secret.json`) fails compilation.
