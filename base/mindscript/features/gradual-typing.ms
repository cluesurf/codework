let loadRaw = fun(flag: Bool) -> Any do
  if flag then return(21) else return("bad") end
end

let doubleCount = fun(n: Int) -> Int do
  return(n * 2)
end

let valid = doubleCount(loadRaw(true))
let invalid = try(fun() -> Int do doubleCount(loadRaw(false)) end)
print([valid, invalid.ok])
