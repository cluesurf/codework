let applyTwice = fun(fn: Int -> Int, value: Int) -> Int do
  return(fn(fn(value)))
end

let result = applyTwice(fun(x: Int) -> Int do x + 3 end, 4)
print(result)
