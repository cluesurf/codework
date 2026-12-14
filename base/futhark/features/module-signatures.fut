module type COUNTER_SIG = {
  type t
  val zero : t
  val inc : t -> t
  val value : t -> i64
}

module Counter : COUNTER_SIG = {
  type t = i64
  def zero : t = 0
  def inc (c: t) : t = c + 1
  def value (c: t) : i64 = c
  def reset (_: t) : t = 0
}

entry main : i64 =
  -- `Counter.reset Counter.zero` fails compilation because `reset` is hidden.
  Counter.value (Counter.inc Counter.zero)
