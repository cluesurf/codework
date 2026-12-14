import "code"

entry main [n] (text: [n]u8) (top_n: i64) : (i64, i64, []i64, []i64, []i64) =
  word_frequency text top_n
