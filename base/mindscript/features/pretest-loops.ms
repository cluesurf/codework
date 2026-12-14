let halvings = fun(n: Int) -> Int do
  let steps = 0
  while n > 1 do
    n = n / 2
    steps = steps + 1
  end
  return(steps)
end

print([halvings(1), halvings(16)])
