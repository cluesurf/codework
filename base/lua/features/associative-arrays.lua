local scores = {
  ada = 95,
  lin = 88,
  sam = 91,
}
scores["lin"] = 92

local function lookup_updated_score(name)
  return scores[name]
end

print(lookup_updated_score("lin"))
print(lookup_updated_score("ada"))
