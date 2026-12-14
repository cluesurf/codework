module interactive_repl {
  // Interactive session with `quint`:
  // >>> val x = 21
  // >>> x * 2
  // 42
  pure val x: int = 21
  pure val result: int = x * 2

  run replSessionTest = assert(result == 42)
}
