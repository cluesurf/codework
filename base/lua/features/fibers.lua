local function run_two_step_fiber()
  local fiber = coroutine.create(function()
    coroutine.yield("step1")
    coroutine.yield("step2")
  end)

  local outputs = {}
  for _ = 1, 2 do
    local ok, value = coroutine.resume(fiber)
    assert(ok)
    outputs[#outputs + 1] = value
  end
  return outputs
end

print(table.concat(run_two_step_fiber(), ", "))
