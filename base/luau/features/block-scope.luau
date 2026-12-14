--!strict
local function blockScopeDemo(): (number, number)
  local total = 10
  local innerTotal = 0
  do
    local total = 25
    innerTotal = total
  end
  return innerTotal, total
end

local innerResult, outerResult = blockScopeDemo()
assert(innerResult == 25 and outerResult == 10)
print(innerResult, outerResult)
