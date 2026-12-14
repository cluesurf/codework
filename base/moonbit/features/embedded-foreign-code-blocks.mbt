// Inline JavaScript target code embedded directly in a MoonBit extern declaration.
extern "js" fn add_fast(a : Int, b : Int) -> Int =
  #|(a, b) => (a + b) | 0

fn main {
  println("\{add_fast(7, 5)} \{add_fast(-3, 9)}")
}
