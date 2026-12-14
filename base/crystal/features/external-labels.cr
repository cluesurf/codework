def copy_range(*, from start_index : Int32, to end_index : Int32) : Int32
  end_index - start_index
end

puts copy_range(from: 3, to: 10)
puts copy_range(from: 0, to: 4)
