def greet(name : String, punctuation : String = "!") : String
  "Hello, #{name}#{punctuation}"
end

puts greet("Ada")
puts greet("Ada", "?")
