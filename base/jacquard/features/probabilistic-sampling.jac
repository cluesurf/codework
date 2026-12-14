multi effect Prob where {
  bernoulli : (Float) -> Bool
}

coin-model : () ->{Prob} Bool
coin-model() = {
  let heads = bernoulli(0.5)
  heads
}
