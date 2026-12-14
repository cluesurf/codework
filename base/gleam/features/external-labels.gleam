pub fn copy_range(from start_index: Int, to end_index: Int) -> Int {
  end_index - start_index
}

pub fn demo() -> #(Int, Int) {
  #(copy_range(from: 3, to: 10), copy_range(from: 0, to: 4))
}
