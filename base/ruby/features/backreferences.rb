def find_duplicate(text)
  match = /\b([a-z]+)\s+\1\b/.match(text)
  match ? match[1] : nil
end

p find_duplicate("the the cat")
p find_duplicate("the cat sat")
