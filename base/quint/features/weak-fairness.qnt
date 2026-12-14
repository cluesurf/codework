module weak_fairness {
  var x: int

  action init = { x' = 0 }

  action inc = all {
    x < 3,
    x' = x + 1,
  }

  action step = inc.orKeep(x)

  // Weak fairness forbids stuttering forever while inc remains continuously enabled.
  temporal reachesThree = inc.weakFair(x) implies eventually(x == 3)
}
