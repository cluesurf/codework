# Format in place with the official formatter:
# crystal tool format src/greet.cr
def greet(name : String) : String
  "Hello, #{name}!"
end

puts greet("Ada")
