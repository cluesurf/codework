/ Counted iteration `count fn/ init` repeats fn an exact number of times.
sumSquares:{[low;high]
  steps:1+high-low
  step:{[state] (1+state 0; (state 1)+(state 0)*state 0)}
  final:steps step/(low;0)
  final 1}

sumSquares[1;5]   / 55
sumSquares[1;3]   / 14
