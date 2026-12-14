// Facade module publicly reexporting math-internal so callers only import prelude.
module prelude

pub import math-internal

pub fun sample-clamped() : (int, int)
  (clamp(15, 0, 10), clamp(-2, 0, 10))

pub fun main()
  val (hi, lo) = sample-clamped()
  println(hi.show ++ ", " ++ lo.show)
