// Run directly without compilation: flux execute hello.flux
import "array"

array.from(rows: [{ message: "Hello, Ada!" }])
    |> yield(name: "hello")
