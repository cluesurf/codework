functions {
  int add_ten_locally(int amount) {
    // Stan passes arguments by value and forbids mutating parameter bindings directly.
    int updated = amount;
    updated = updated + 10;
    return updated;
  }
}

generated quantities {
  int price = 50;
  int raised_price = add_ten_locally(price); // 60; caller price stays 50
  int zero_price = 0;
  int raised_zero = add_ten_locally(zero_price); // 10; caller zero_price stays 0
}
