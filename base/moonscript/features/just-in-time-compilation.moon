-- Runs hot loops on LuaJIT's trace compiler (tiers up to native machine code)
sum_step = (n) ->
  total = 0
  for i = 1, n
    total += i
  total

if jit then jit.on!
print sum_step 100000
