def count_long_words(words : Array(String)) : Int32
  matched = [] of Int32
  words.each do |word|
    if (length = word.size) > 3
      matched << length
    end
  end
  matched.size
end

puts count_long_words(["cat", "apple", "dog", "banana"])
puts count_long_words(["a", "to", "be"])
