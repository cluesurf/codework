def threaded_sum(first_values, second_values)
  results = [0, 0]

  first_thread = Thread.new { results[0] = first_values.sum }
  second_thread = Thread.new { results[1] = second_values.sum }

  first_thread.join
  second_thread.join

  results[0] + results[1]
end

puts threaded_sum([1, 2, 3], [4, 5, 6])
