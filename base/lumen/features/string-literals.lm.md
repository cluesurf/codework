cell main() -> Bool
  let greeting: String = "Hello, \"world\"\n"
  return ends_with(greeting, "\n") and contains(greeting, "\"world\"")
end
