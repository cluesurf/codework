module stuttering_steps {
  var count: int

  action init = { count' = 0 }
  action nextStep = { count' = count + 1 }

  // orKeep(count) permits stuttering steps where count remains unchanged.
  action step = nextStep.orKeep(count)

  temporal spec = init and always(nextStep.orKeep(count))

  run stutteringTest = {
    init
      .then(nextStep)
      .then(assert(count == 1))
      .then({ count' = count })
      .then(assert(count == 1))
      .then(nextStep)
      .then(assert(count == 2))
  }
}
