fn totalWordLength() -> i32 {
  let words: [str; 3] = ["ant", "bear", "cat"];
  let mut total: i32 = 0;
  for word in words {
    total = total + len(word);
  }
  return total;
}

fn main() -> i32 {
  return totalWordLength();
}
