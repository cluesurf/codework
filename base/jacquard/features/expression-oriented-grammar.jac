parity-label : (Int) ->{} Text
parity-label(n) = {
  let label = if n % 2 == 0 then "even" else "odd"
  label
}
