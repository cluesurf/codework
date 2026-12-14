// Interactive session via: flux repl
// > x = 21
// > x * 2
// 42
import "array"

x = 21
result = x * 2

array.from(rows: [{ result: result }]) |> yield(name: "repl")
