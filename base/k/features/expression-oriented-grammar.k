/ Every conditional in K is an expression that produces a value directly.
parity:{[number]
  label:$[0=2!number;"even";"odd"]
  label}

parity 4   / "even"
parity 7   / "odd"
