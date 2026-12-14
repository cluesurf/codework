local function dynamic_sequence()
  local slot = 10
  local sum = slot + 5
  slot = "ten"
  local length = #slot
  return { sum, length }
end

local results = dynamic_sequence()
print(results[1], results[2])
