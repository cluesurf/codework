-- String literals in Futhark are UTF-8 byte arrays ([n]u8).
def greeting : [15]u8 = "Hello, \"world\"\n"

entry main : (i64, bool) =
  (length greeting, greeting[14] == '\n')
