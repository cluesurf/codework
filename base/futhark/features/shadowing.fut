def parse_digits [n] (digits: [n]u8) : i64 =
  loop acc = 0i64 for d in digits do
    acc * 10 + i64.u8 (d - '0')

def shadow_demo : i64 =
  let value = "42"
  let value = parse_digits value
  let value = value * 2
  in value

entry main : i64 =
  shadow_demo
