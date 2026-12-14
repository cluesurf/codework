module anonymous_records {
  pure def summarize(entry: { name: str, score: int }): (str, int) =
    (entry.name, entry.score)

  pure val result = summarize({ name: "Ada", score: 95 })

  run anonymousRecordsTest = assert(result == ("Ada", 95))
}
