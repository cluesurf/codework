class MathTools {
  /**
   * Doubles the given number.
   * @param n The input number to double.
   * @returns Twice the input value.
   */
  pub static double(n: num): num {
    return n * 2;
  }
}

assert(MathTools.double(6) == 12);
