--!strict
local function halvings(n: number): number
  local value = n
  local count = 0
  while value > 1 do
    value //= 2
    count += 1
  end
  return count
end

assert(halvings(16) == 4)
assert(halvings(1) == 0)
print(halvings(16), halvings(1))
