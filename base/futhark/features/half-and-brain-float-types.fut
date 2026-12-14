def half_sum : f16 =
  1.5f16 + 2.25f16

def quantized : f16 =
  f16.f64 1000.5

entry main : (i32, f16, f16) =
  (f16.num_bits / 8, half_sum, quantized)
