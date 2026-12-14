// `gleam check` emits exact file/line/column spans and actionable suggestions:
//   total_cout -> Unknown variable `total_cout`. Did you mean `total_count`?
//   count = 2  -> Bindings are immutable; use `let count = 2` to shadow.
pub fn compute_total() -> Int {
  let count = 1
  let count = count + 1
  let total_count = count * 10
  total_count
}
