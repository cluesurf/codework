def total_chars(words : Array(String)) : Int32
  total = 0
  words.each do |word|
    total += word.size
  end
  total
end

puts total_chars(["ant", "bear", "cat"])
puts total_chars([] of String)
