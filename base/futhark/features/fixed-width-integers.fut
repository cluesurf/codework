def small : i8 = 127
def port : u16 = 65535
def counter : i64 = 1_000_000_000_000

entry main : ((i8, i32), (u16, i32), (i64, i32)) =
  ( (small, i8.num_bits / 8)
  , (port, u16.num_bits / 8)
  , (counter, i64.num_bits / 8)
  )
