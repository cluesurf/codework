call_counter = 0
get_index = ->
  call_counter += 1
  2

bump_slot = (counts, idx_fn) ->
  idx = idx_fn!
  counts[idx] += 5

counts = {10, 20, 30}
bump_slot counts, get_index
print counts[2], call_counter
