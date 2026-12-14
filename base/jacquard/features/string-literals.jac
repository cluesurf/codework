check-greeting() = {
  let greeting = "Hello, \"world\"\n"
  let has-quote = text.contains?(greeting, "\"world\"")
  let ends-lf = text.ends-with?(greeting, "\n")
  (has-quote, ends-lf)
}
