module {
  /// Doubles an integer value.
  ///
  /// Parameters:
  /// - `n`: The signed integer to multiply by two.
  ///
  /// Returns: Twice the input value `n`.
  public func double(n : Int) : Int {
    n * 2
  };

  public func verify() : Bool {
    double(6) == 12
  };
};
