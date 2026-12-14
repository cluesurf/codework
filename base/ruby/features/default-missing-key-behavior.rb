def count_words(words)
  counts = Hash.new(0)
  words.each { |word| counts[word] += 1 }
  counts
end

counts = count_words(["apple", "pear", "apple"])
p counts
puts counts["banana"]
