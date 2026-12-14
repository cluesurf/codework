type book [n] = {title: [n]u8, pages: i64}

def three_digits (n: i64) : [3]u8 =
  [ u8.i64 (n / 100) + '0'
  , u8.i64 ((n / 10) % 10) + '0'
  , u8.i64 (n % 10) + '0'
  ]

def format_book [n] (item: book [n]) : []u8 =
  item.title ++ " (" ++ three_digits item.pages ++ " pages)"

entry main : []u8 =
  let sicp : book [4] = {title = "SICP", pages = 657}
  in format_book sicp
