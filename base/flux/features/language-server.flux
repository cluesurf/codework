// Served by flux-lsp for hover type (name: string) => string and go-to-definition.
import "array"

greet = (name) => "Hello, ${name}!"

array.from(rows: [{ greeting: greet(name: "Ada") }]) |> yield(name: "lsp_demo")
