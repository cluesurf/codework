functions {
  void describe(int value) {
    print("int: ", value);
  }

  void describe(real value) {
    print("real: ", value);
  }

  void describe(int first, int second) {
    print("pair: ", first + second);
  }
}

transformed data {
  describe(42);    // int: 42
  describe(3.5);   // real: 3.5
  describe(3, 4);  // pair: 7
}
