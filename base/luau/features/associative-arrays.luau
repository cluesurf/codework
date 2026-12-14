--!strict
local scores: { [string]: number } = {
  ada = 95,
  lin = 88,
  sam = 91,
}

scores["lin"] = 92

assert(scores["lin"] == 92 and scores["ada"] == 95)
print(scores["lin"], scores["ada"])
