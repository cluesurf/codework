--!strict
local function bumpSlot(counts: { number }, getIndex: () -> number): ()
  counts[getIndex()] += 5
end

local callCounter = 0
local function selectSecond(): number
  callCounter += 1
  return 2
end

local counts = { 10, 20 }
bumpSlot(counts, selectSecond)

assert(counts[1] == 10 and counts[2] == 25 and callCounter == 1)
print(counts[1], counts[2], callCounter)
