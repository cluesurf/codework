let base = 10

let addBase = fun(x: Int) -> Int do
  return(x + base)
end

let caller = fun() -> Int do
  let base = 100
  return(addBase(5))
end

print(caller())
