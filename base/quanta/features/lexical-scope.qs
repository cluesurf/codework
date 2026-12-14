contract LexicalDemo {
  const base: i64 = 10;

  fn addBase(x: i64) -> i64 {
    return x + base;
  }

  entry verify_lexical() {
    let base: i64 = 100;
    let result: i64 = addBase(5);
    guard result == 15;
    guard base == 100;
  }
}
