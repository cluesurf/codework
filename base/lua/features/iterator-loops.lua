local function total_chars(words)
  local total = 0
  for _, word in ipairs(words) do
    total = total + #word
  end
  return total
end

print(total_chars({ "ant", "bear", "cat" }))
print(total_chars({}))
