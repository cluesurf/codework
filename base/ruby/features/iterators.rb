def odd_square_sum(items)
  items.lazy.select(&:odd?).map { |value| value * value }.sum
end

puts odd_square_sum([1, 2, 3, 4, 5])
