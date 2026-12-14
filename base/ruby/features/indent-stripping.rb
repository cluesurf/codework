def build_poem
  <<~POEM
    first
      second
  POEM
end

poem = build_poem
p poem.lines.map(&:chomp)
puts poem.start_with?("first")
