def line_total (unit_price: i64) (quantity: i64) : i64 =
  unit_price * quantity

entry main : i64 =
  -- Passing an f64 or byte array here is rejected statically at compile time.
  line_total 15 3
