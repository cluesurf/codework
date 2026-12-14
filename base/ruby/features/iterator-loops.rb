def total_chars(words)
  total = 0
  for word in words
    total += word.length
  end
  total
end

puts total_chars(["ant", "bear", "cat"])
puts total_chars([])
