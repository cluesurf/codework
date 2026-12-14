module Counter

// A companion interface `Counter.fsti` exposes only `t`, `zero`, `inc`, and `value`,
// keeping internal helpers like `reset` inaccessible to external callers.
type t = nat

val zero : t
let zero = 0

val inc : t -> t
let inc c = c + 1

val value : t -> nat
let value c = c

private let reset (_ : t) : t = 0

let verify_counter () : Lemma (value (inc zero) == 1) = ()
