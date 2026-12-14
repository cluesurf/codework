def count_long_words(words)
  count = 0
  words.each do |word|
    if (length = word.length) > 3
      count += 1
    end
  end
  count
end

puts count_long_words(["cat", "apple", "dog", "banana"])
puts count_long_words(["a", "to", "be"])
