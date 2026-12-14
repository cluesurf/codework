module [limit, take_int32, take_float64]

# Untyped numeric literals have type `Num *` and coerce to each call site's target type.
limit = 10

take_int32 : I32 -> I32
take_int32 = |x| x

take_float64 : F64 -> F64
take_float64 = |y| y

expect take_int32(limit) == 10i32
expect take_float64(limit) == 10.0f64
