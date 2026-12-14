def bump_slot(counts : Array(Int32), get_index : -> Int32) : Array(Int32)
  counts[get_index.call] += 5
  counts
end

call_counter = 0
counts = [10, 20]
get_index = -> do
  call_counter += 1
  1
end

bump_slot(counts, get_index)
puts "#{counts.inspect} calls=#{call_counter}"
