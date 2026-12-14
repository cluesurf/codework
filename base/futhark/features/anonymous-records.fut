def two_digits (n: i64) : [2]u8 =
  [u8.i64 (n / 10) + '0', u8.i64 (n % 10) + '0']

def format_summary (record: {name: [3]u8, score: i64}) : []u8 =
  record.name ++ ": " ++ two_digits record.score

entry main : []u8 =
  format_summary {name = "Ada", score = 95}
