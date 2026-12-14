spec "pure-normalizer" {
  version "0.1.0"
}

behavior normalize_name "Trim whitespace deterministically without ambient I/O" {
  status   verified
  contract "normalize_name(\" Ada \") == \"Ada\" with zero clock, filesystem, or env access"

  verify unit "returns deterministic result \"Ada\""
}
