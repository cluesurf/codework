// Canonical layout produced by: flux fmt greet.flux
import "array"

greet = (name) => {
    message = "Hello, ${name}!"
    return message
}

array.from(rows: [{ greeting: greet(name: "Ada") }]) |> yield(name: "greet")
