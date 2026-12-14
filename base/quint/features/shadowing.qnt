module shadowing {
  pure def shadowDemo(): int = {
    val value = "42"
    {
      val value = if (value == "42") 42 else 0
      {
        val value = value * 2
        value
      }
    }
  }

  run shadowingTest = assert(shadowDemo() == 84)
}
