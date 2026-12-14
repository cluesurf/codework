module string_literals {
  pure val greeting: str = "Hello, \"world\"\n"
  pure val expected: str = "Hello, \"world\"\n"
  pure val hasEscapes: bool = greeting == expected and greeting != "Hello, world"

  run stringLiteralTest = assert(hasEscapes)
}
