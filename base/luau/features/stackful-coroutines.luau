--!strict
local function yieldSteps(): ()
  coroutine.yield("step-1")
  coroutine.yield("step-2")
end

local worker = coroutine.create(function(): string
  yieldSteps()
  return "done"
end)

local _, first = coroutine.resume(worker)
local _, second = coroutine.resume(worker)
local _, final = coroutine.resume(worker)

assert(first == "step-1" and second == "step-2" and final == "done")
print(first, second, final)
