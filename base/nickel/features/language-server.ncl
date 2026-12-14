# Hover types and go-to-definition are served by the official Nickel Language Server (`nls`).
{
  greet
    | String -> String
    | doc "Return a greeting for the supplied name."
    = fun name => "Hello, %{name}!",

  sample = greet "Ada",
}
