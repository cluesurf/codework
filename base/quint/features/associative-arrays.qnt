module associative_arrays {
  pure val initialScores: str -> int = Map(
    "ada" -> 95,
    "lin" -> 88,
    "sam" -> 91,
  )

  pure val updatedScores: str -> int = initialScores.set("lin", 92)

  pure def lookupUpdatedScore(name: str): int =
    updatedScores.get(name)

  run associativeArrayTest = {
    assert(lookupUpdatedScore("lin") == 92 and lookupUpdatedScore("ada") == 95)
  }
}
