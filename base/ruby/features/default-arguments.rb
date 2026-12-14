def greet(name, punctuation = "!")
  "Hello, #{name}#{punctuation}"
end

puts greet("Ada")
puts greet("Ada", "?")
