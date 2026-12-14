def extractClickX:
  select(.type == "click")
  | . as { x: $x }
  | $x;

{ type: "click", x: 140, timestamp: 1700000000 } | extractClickX
