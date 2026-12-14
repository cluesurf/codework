def take_i32 (x: i32) : i32 = x
def take_f64 (y: f64) : f64 = y

entry main : (i32, f64) =
  -- Unadorned integer literal `10` coerces directly to each parameter type.
  (take_i32 10, take_f64 10)
