probeCount:integer := 0

[safeDivides(divisor:integer, dividend:integer) : boolean ->
  (divisor != 0) and (dividend mod divisor = 0)]

[probeSideEffect() : boolean ->
  probeCount :+ 1,
  true]

[main() : void ->
  let ok := safeDivides(0, 10),
      shorted := true or probeSideEffect() in
    printf("ok=~A shorted=~A probes=~A\n", ok, shorted, probeCount)]
