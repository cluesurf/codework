def sum_spawned_products : Int32
  results = Channel(Int32).new(2)

  spawn { results.send(6 * 7) }
  spawn { results.send(3 * 5) }

  results.receive + results.receive
end

puts sum_spawned_products
