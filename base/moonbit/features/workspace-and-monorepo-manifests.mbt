// Multi-package module layout under one shared `moon.mod.json`:
//   math_lib/moon.pkg.json   -> exports `pub fn add(a : Int, b : Int) -> Int`
//   app_bin/moon.pkg.json    -> { "is-main": true, "import": ["example/workspace/math_lib"] }
// Build and run together: `moon run app_bin`
pub fn add(a : Int, b : Int) -> Int {
  a + b
}

fn main {
  println(add(2, 3))
}
