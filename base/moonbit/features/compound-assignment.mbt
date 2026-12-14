fn bump_slot(counts : Array[Int], get_index : () -> Int) -> Unit {
  counts[get_index()] += 5
}

fn main {
  let counts = [10, 20]
  let mut call_counter = 0
  bump_slot(counts, fn() {
    call_counter += 1
    1
  })
  println("\{counts} calls=\{call_counter}")
}
