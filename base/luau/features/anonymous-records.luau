--!strict
local function formatSummary(entry: { name: string, score: number }): string
  return `{entry.name}: {entry.score}`
end

local summary = formatSummary({ name = "Ada", score = 95 })
assert(summary == "Ada: 95")
print(summary)
