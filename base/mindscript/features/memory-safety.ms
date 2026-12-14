let sumValues = fun(values: [Int]) -> Int do
  let total = 0
  for v in iter(values) do
    total = total + v
  end
  return(total)
end

let numbers = [2, 4, 6]
let initialSum = sumValues(numbers)
push(numbers, 8)
print([initialSum, sumValues(numbers)])
