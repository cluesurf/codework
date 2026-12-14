fn display_name(nickname: *str) -> str {
  if nickname == null {
    return "guest";
  }
  return *nickname;
}

fn main() -> i32 {
  let nickname: *str = null;
  println(display_name(nickname));
  return 0;
}
