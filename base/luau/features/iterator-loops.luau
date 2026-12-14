--!strict
local function totalChars(words: { string }): number
  local total = 0
  for _, word in words do
    total += #word
  end
  return total
end

assert(totalChars({ "ant", "bear", "cat" }) == 10)
assert(totalChars({}) == 0)
print(totalChars({ "ant", "bear", "cat" }), totalChars({}))
