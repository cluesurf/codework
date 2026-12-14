def bump_slot(counts, get_index)
  counts[get_index.call] += 5
end

call_counter = 0
counts = [10, 20]
get_index = lambda do
  call_counter += 1
  1
end

bump_slot(counts, get_index)
p counts
puts call_counter
