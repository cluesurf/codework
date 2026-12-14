import gleam/list

pub fn derive_version(base: List(Int), item: Int) -> #(List(Int), List(Int)) {
  let next = list.append(base, [item])
  #(base, next)
}

pub fn demo() -> #(List(Int), List(Int)) {
  derive_version([1, 2, 3], 4)
}
