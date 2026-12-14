module expression_blocks {
  pure val area: int = {
    val width = 6
    val height = 7
    width * height
  }

  // width and height exist only inside the block above and are unbound here.
  run expressionBlockTest = assert(area == 42)
}
