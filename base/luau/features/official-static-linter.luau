--!strict
-- Run the official Luau static analyzer and linter:
-- luau-analyze official-static-linter.luau
-- Emits LocalUnused on `temp` and flags the redundant `flag == true` check.
local function checkFlagVerbose(flag: boolean): boolean
  local temp = 5
  if flag == true then
    return true
  end
  return false
end

local function checkFlagClean(flag: boolean): boolean
  return flag
end

print(checkFlagVerbose(true), checkFlagClean(true))
