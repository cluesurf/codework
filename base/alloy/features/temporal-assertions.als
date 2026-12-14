one sig Bus {
  var req: lone Int,
  var ack: lone Int
}

pred reqHigh { Bus.req = 1 }
pred ackHigh { Bus.ack = 1 }

assert ackTwoCyclesAfterReq {
  always (reqHigh implies after after ackHigh)
}

check ackTwoCyclesAfterReq for 5 steps, 3 Int
