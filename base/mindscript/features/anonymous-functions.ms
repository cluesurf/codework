let makeAdder = fun(step: Int) -> (Int -> Int) do
  return(fun(x: Int) -> Int do
    return(x + step)
  end)
end

let addFive = makeAdder(5)
print(addFive(7))
