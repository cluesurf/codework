--!strict
local function computeFinalScore(): number
  local score = 10
  score = score + 15
  score = 40
  return score
end

local finalScore = computeFinalScore()
assert(finalScore == 40)
print(finalScore)
