module temporal_assertions {
  var req: int
  var ack: int
  var countdown: int
  var violated: bool

  action init = all { req' = 0, ack' = 0, countdown' = -1, violated' = false }

  action tick(nextReq: int, nextAck: int) = all {
    req' = nextReq,
    ack' = nextAck,
    violated' = violated or (countdown == 1 and nextAck != 1),
    countdown' = if (nextReq == 1) 2 else if (countdown > 0) countdown - 1 else -1,
  }

  temporal reqImpliesAckInTwoCycles = always(not(violated))

  run passingTraceTest = {
    init
      .then(tick(1, 0))
      .then(tick(0, 0))
      .then(tick(0, 1))
      .then(assert(not(violated)))
  }

  run missingAckDetectedTest = {
    init
      .then(tick(1, 0))
      .then(tick(0, 0))
      .then(tick(0, 0))
      .then(assert(violated))
  }
}
