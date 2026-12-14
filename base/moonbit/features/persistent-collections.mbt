// Uses MoonBit's standard persistent vector library (`@immut/vector`).
fn derive_version(
  base : @immut/vector.Vector[Int],
  value : Int,
) -> (@immut/vector.Vector[Int], @immut/vector.Vector[Int]) {
  let next = base.push(value)
  (base, next)
}

fn main {
  let base = @immut/vector.Vector([1, 2, 3])
  let (original, updated) = derive_version(base, 4)
  println("base=\{original} next=\{updated}")
}
