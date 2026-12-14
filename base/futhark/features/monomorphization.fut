-- Parametric modules are fully monomorphized at compile time with zero boxing.
module mk_adder (N: numeric) = {
  def add_pair (left: N.t) (right: N.t) : N.t =
    N.(left + right)
}

module add_i32 = mk_adder i32
module add_f64 = mk_adder f64

entry main : ((i32, i32), (f64, i32)) =
  ( (add_i32.add_pair 4 7, i32.num_bits / 8)
  , (add_f64.add_pair 1.5 3.0, f64.num_bits / 8)
  )
