entry main : (i32, i32, i32) =
  let left_shifted = 3i32 << 2
  let arithmetic_right = (-16i32) >> 2
  let logical_right = (-16i32) >>> 2
  in (left_shifted, arithmetic_right, logical_right)
