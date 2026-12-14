def exact_half_plus : f64 = 0x1.8p-1
def sixteen : f64 = 0x1.0p4

entry main : (bool, f64) =
  (exact_half_plus == 0.75, sixteen)
