multi effect Flip where {
  flip : () -> Bool
}

chooseSum : () ->{Flip} Int
chooseSum() = {
  let a = if flip() then 10 else 1
  let b = if flip() then 10 else 1
  a + b
}

all-sums = handle chooseSum() {
  | return total -> [total]
  | flip() resume k -> list.concat(k(true), k(false))
}
