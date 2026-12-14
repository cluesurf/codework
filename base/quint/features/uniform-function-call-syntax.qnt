module uniform_function_call_syntax {
  pure val shouted: str -> str = Map(
    "hello" -> "HELLO!",
    "quint" -> "QUINT!",
  )

  pure def shout(text: str): str =
    if (shouted.keys().contains(text)) shouted.get(text) else text

  // Dot-call UFCS passes the receiver as the first argument to shout.
  pure val result: str = "hello".shout()

  run ufcsTest = assert(result == "HELLO!")
}
