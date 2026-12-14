def build_poem : String
  <<-POEM
    first
      second
    POEM
end

poem = build_poem
puts poem.lines.inspect
puts poem.starts_with?("first")
