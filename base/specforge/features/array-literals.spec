spec "prime-list" {
  version "0.1.0"
}

type prime_number "Prime integer element" {
  status verified
}

type sequence_summary "Tuple (length, first, last) for [2, 3, 5, 7, 11]" {
  status verified
}

behavior inspect_primes "Construct literal primes = [2, 3, 5, 7, 11] and summarize" {
  status   verified
  contract "Returns (5, 2, 11) for [2, 3, 5, 7, 11]"
  types    [prime_number, sequence_summary]

  verify unit "length is 5, first is 2, last is 11"
}
