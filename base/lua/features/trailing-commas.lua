local colors = {
  "red",
  "green",
  "blue",
}

-- Lua accepts trailing commas in table constructors (lists and option records)
local function join_two(pair)
  return pair.first .. "-" .. pair.second
end

local joined = join_two({
  first = "red",
  second = "blue",
})

print(#colors)
print(joined)
