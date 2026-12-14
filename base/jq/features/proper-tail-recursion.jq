# Zero-argument self-tail calls execute in constant stack space in jq.
def sumTo:
  if .[0] <= 0 then .[1]
  else [.[0] - 1, .[1] + .[0]] | sumTo
  end;

[100000, 0] | sumTo
