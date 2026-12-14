fn joinTwo(
  first: str,
  second: str,
) -> str {
  return concat(first, second);
}

fn main() -> i32 {
  let colors: [str; 3] = [
    "red",
    "green",
    "blue",
  ];
  println(joinTwo(colors[0], colors[2]));
  return 0;
}
