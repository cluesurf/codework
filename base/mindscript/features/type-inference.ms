let numbers = [1, 2, 3]
let total = 0

for n in iter(numbers) do
  let doubled = n * 2
  total = total + doubled
end

print(total)
