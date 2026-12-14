import gleam/list

pub fn total() {
  let items = [1, 2, 3]
  let doubled = list.map(items, fn(x) { x * 2 })
  list.fold(doubled, 0, fn(acc, x) { acc + x })
}
