parity n =
  let label = if (== (% n 2) 0) { "even" } else { "odd" }
  label

main = ((parity 4), (parity 7))
