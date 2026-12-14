module set_literals {
  pure val tags: Set[str] = Set("red", "blue", "red", "green")

  pure def uniqueTagCount(): int = tags.size()

  run setLiteralTest = assert(uniqueTagCount() == 3)
}
