cell parityLabel(n: Int) -> String
  let label = if n % 2 == 0
    "even"
  else
    "odd"
  end
  return label
end
