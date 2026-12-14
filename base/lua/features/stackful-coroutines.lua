local function emit_steps()
  coroutine.yield("step-1")
  coroutine.yield("step-2")
end

local worker = coroutine.create(function()
  emit_steps()
  return "done"
end)

for _ = 1, 3 do
  local ok, value = coroutine.resume(worker)
  assert(ok)
  print(value)
end
