multi effect Prob where {
  bernoulli : (Float) -> Bool
  observe : (Bool) -> Unit
}

two-coins : () ->{Prob} Bool
two-coins() = {
  let a = bernoulli(0.5)
  let b = bernoulli(0.5)
  observe(a || b)
  a
}

-- Exact enumeration handler yields posterior P(a = true) = 2/3, P(a = false) = 1/3
posterior = prob.enumerate(two-coins)
