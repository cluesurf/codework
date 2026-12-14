class MathDocs {
  /**
   * Doubles the supplied integer value.
   *
   * @param n input integer value
   * @return twice the input value
   */
  public static function doubleValue(n : int) : int {
    return n * 2
  }
}

print(MathDocs.doubleValue(6))
