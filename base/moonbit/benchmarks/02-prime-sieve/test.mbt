fn main {
  let args = @env.args()
  let limit = if args.length() > 1 {
    let parsed = @strconv.parse_int(args[1]) catch { _ => 1000000 }
    if parsed < 0 { 0 } else { parsed }
  } else {
    1000000
  }

  let (count, last_prime, sum) = sieve_primes(limit)
  println("\{count} \{last_prime} \{sum}")
}
