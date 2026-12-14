fn parse_int_or(s : String, fallback : Int) -> Int {
  let len = s.length()
  if len == 0 {
    return fallback
  }
  let mut i = 0
  let mut neg = false
  let first = s.code_unit_at(0).to_int()
  if first == 45 {
    neg = true
    i = 1
  } else if first == 43 {
    i = 1
  }
  if i >= len {
    return fallback
  }
  let mut val = 0
  while i < len {
    let c = s.code_unit_at(i).to_int()
    if c < 48 || c > 57 {
      return fallback
    }
    val = val * 10 + (c - 48)
    i = i + 1
  }
  if neg { -val } else { val }
}

fn main {
  let args = @env.args()
  let limit = if args.length() > 1 {
    let parsed = parse_int_or(args[1], 1000000)
    if parsed < 0 { 0 } else { parsed }
  } else {
    1000000
  }

  let (count, last_prime, sum) = sieve_primes(limit)
  println("\{count} \{last_prime} \{sum}")
}
