// `moon build` and `moon check` cache per-package syntax and type queries:
// editing `compute` inside package `module_b` reuses cached `module_a` queries.
fn module_a_offset() -> Int {
  10
}

fn module_b_compute(x : Int) -> Int {
  x + module_a_offset()
}

fn main {
  println(module_b_compute(32))
}
