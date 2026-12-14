test_block = ->
  total = 10
  local inner_total
  do
    local total
    total = 25
    inner_total = total
  inner_total, total

print test_block!
