emit_two = ->
  coroutine.yield "first"
  coroutine.yield "second"

co = coroutine.create ->
  emit_two!
  "done"

_, a = coroutine.resume co
_, b = coroutine.resume co
_, c = coroutine.resume co
print a, b, c
