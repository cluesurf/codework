def port : i64 = 8080

-- Reassigning `port = 9090` is impossible because Futhark has no mutable
-- reassignment statement; every binding stays fixed once introduced.
def next_port : i64 =
  port + 1

entry main : (i64, i64) =
  (port, next_port)
