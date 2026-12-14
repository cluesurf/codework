--!strict
local function recordSign(n: number, log: { string }): ()
  if n > 0 then
    table.insert(log, "pos")
  elseif n == 0 then
    table.insert(log, "zero")
  else
    table.insert(log, "neg")
  end
end

local entries: { string } = {}
recordSign(4, entries)
recordSign(0, entries)
recordSign(-9, entries)
print(table.concat(entries, ", "))
