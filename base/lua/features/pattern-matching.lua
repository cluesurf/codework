local function match_value(value, cases)
  for _, entry in ipairs(cases) do
    if entry.when(value) then
      return entry.result
    end
  end
  error("non-exhaustive match for: " .. tostring(value))
end

local function classify_score(score)
  return match_value(score, {
    { when = function(s) return s == 100 end, result = "perfect" },
    { when = function(s) return s >= 80 and s <= 99 end, result = "strong" },
    { when = function(s) return s >= 60 and s <= 79 end, result = "passing" },
    { when = function() return true end, result = "retry" },
  })
end

print(classify_score(100))
print(classify_score(88))
print(classify_score(65))
print(classify_score(42))
