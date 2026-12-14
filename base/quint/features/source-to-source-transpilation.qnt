module greet_transpile {
  pure val greetings: str -> str = Map("Ada" -> "Hello, Ada!")

  // Transpile to readable TLA+ or Apalache IR with:
  // quint compile --target=tlaplus source-to-source-transpilation.qnt
  pure def greet(name: str): str =
    if (greetings.keys().contains(name)) greetings.get(name) else name

  run greetTest = assert(greet("Ada") == "Hello, Ada!")
}
