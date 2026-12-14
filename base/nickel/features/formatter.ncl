# Format with Nickel's official Topiary-backed formatter: `nickel format formatter.ncl`
let greet : String -> String = fun name =>
  "Hello, %{name}!"
in
{
  greeting = greet "Ada",
}
