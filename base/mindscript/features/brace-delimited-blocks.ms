let clamp = fun(value: Int, low: Int, high: Int) -> Int do
  let bounds = { low: low, high: high }
  if value < bounds.low then
    return(bounds.low)
  elif value > bounds.high then
    return(bounds.high)
  else
    return(value)
  end
end

print([clamp(-3, 0, 10), clamp(5, 0, 10), clamp(14, 0, 10)])
