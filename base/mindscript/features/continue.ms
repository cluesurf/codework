let items = [3, -1, 4, -2, 5]
let total = 0

for item in iter(items) do
  if item < 0 then
    continue(null)
  end
  total = total + item
end

print(total)
