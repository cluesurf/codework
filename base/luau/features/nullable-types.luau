--!strict
local function findNick(id: number): string?
  if id == 1 then
    return "ada"
  end
  return nil
end

local function nickLength(id: number): number
  local nick = findNick(id)
  if nick == nil then
    return 0
  end
  return #nick
end

assert(nickLength(1) == 3)
assert(nickLength(9) == 0)
print(nickLength(1), nickLength(9))
