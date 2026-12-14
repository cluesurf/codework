module strong_fairness {
  var lockFree: bool
  var state: str

  action init = all { lockFree' = true, state' = "waiting" }

  action enter = all { lockFree, state == "waiting", lockFree' = false, state' = "in_cs" }
  action contend = all { lockFree, lockFree' = false, state' = state }
  action release = all { not(lockFree), lockFree' = true, state' = "waiting" }

  action step = any { enter, contend, release }

  // Strong fairness ensures intermittently enabled enter eventually fires.
  temporal liveness =
    enter.strongFair((lockFree, state)) implies eventually(state == "in_cs")
}
