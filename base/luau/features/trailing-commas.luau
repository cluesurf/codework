--!strict
-- Luau allows trailing commas in table constructors and table type annotations.
type ColorPair = {
  first: string,
  second: string,
}

local colors: { string } = {
  "red",
  "green",
  "blue",
}

local function joinTwo(pair: ColorPair): string
  return pair.first .. "-" .. pair.second
end

local joined = joinTwo({
  first = "red",
  second = "blue",
})

print(#colors)
print(joined)
