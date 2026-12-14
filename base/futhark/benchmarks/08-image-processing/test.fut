import "code"

entry main [in_h][in_w] (rgb: [in_h][in_w][3]u8) (out_w: i64) (out_h: i64) : ([out_h][out_w]u8, u8, u8, f64, i64) =
  process_image rgb out_w out_h
