module language_server_demo {
  pure val greetings: str -> str = Map("Ada" -> "Hello, Ada!")

  /// Greets a caller by name; quint-language-server reports hover signature
  /// (str) => str and resolves go-to-definition to this declaration span.
  pure def greet(name: str): str =
    if (greetings.keys().contains(name)) greetings.get(name) else name

  run lspTest = assert(greet("Ada") == "Hello, Ada!")
}
