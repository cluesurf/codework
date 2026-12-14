module documentation_comments {
  /// Doubles an integer value.
  /// @param n Input integer to scale.
  /// @returns Two times n.
  pure def double(n: int): int = 2 * n

  run doubleTest = assert(double(6) == 12)
}
