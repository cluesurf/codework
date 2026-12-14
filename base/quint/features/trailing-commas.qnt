module trailing_commas {
  pure val colors: List[str] = [
    "red",
    "green",
    "blue",
  ]

  pure val joinedPairs: (str, str) -> str = Map(
    ("red", "blue") -> "red-blue",
    ("green", "blue") -> "green-blue",
  )

  pure def joinTwo(
    first: str,
    second: str,
  ): str =
    joinedPairs.get((first, second))

  run trailingCommasTest = {
    assert(colors.length() == 3 and joinTwo("red", "blue",) == "red-blue")
  }
}
