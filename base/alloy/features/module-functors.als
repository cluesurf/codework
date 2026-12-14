module makeCounter[Step]
open util/integer

// Parameterized module instantiated with a concrete Step signature
sig Counter {
  step: one Step,
  delta: Step -> one Int
}

fun increment[c: Counter, base: Int]: Int {
  add[base, c.step.(c.delta)]
}

run { some c: Counter | c.step.(c.delta) = 5 and increment[c, 10] = 15 } for 2, 6 Int
