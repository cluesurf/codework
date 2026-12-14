def small = 255u8
def wide = 1000i64
def ratio = 0.5f32

entry main : ((u8, i32), (i64, i32), (f32, i32)) =
  ( (small, u8.num_bits / 8)
  , (wide, i64.num_bits / 8)
  , (ratio, f32.num_bits / 8)
  )
