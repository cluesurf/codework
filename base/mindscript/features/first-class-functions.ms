let addOne = fun(x: Int) -> Int do x + 1 end
let square = fun(x: Int) -> Int do x * x end

let operations = [addOne, square]
let value = 3
for op in iter(operations) do
  value = op(value)
end

print(value)
