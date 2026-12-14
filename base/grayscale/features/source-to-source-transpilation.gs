// Transpile to readable C with `grayscale emit-c greet.gs -o greet.c` and compile with cc.
fn greet(name: str) -> str {
  return format("Hello, {}!", name);
}

fn main() -> i32 {
  println(greet("Ada"));
  return 0;
}
