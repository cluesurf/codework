module block_scope {
  pure def blockScopeDemo(): (int, int) = {
    val total = 10
    val innerTotal = {
      val total = 25
      total
    }
    (innerTotal, total)
  }

  run blockScopeTest = assert(blockScopeDemo() == (25, 10))
}
