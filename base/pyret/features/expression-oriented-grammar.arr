fun parity-label(n :: Number) -> String:
  label = if num-modulo(n, 2) == 0:
    "even"
  else:
    "odd"
  end
  label
where:
  parity-label(8) is "even"
  parity-label(7) is "odd"
end
