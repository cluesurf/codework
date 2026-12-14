module type DISTANCE = {
  type t
  val of_int : i64 -> t
  val add : t -> t -> t
  val to_int : t -> i64
}

module Meters : DISTANCE = {
  type t = i64
  def of_int (n: i64) : t = n
  def add (a: t) (b: t) : t = a + b
  def to_int (m: t) : i64 = m
}

entry main : i64 =
  -- `Meters.of_int 3 + 4` is a compile-time error because `Meters.t` is opaque.
  Meters.to_int (Meters.add (Meters.of_int 3) (Meters.of_int 4))
