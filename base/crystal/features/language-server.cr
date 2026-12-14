# Crystalline (LSP server for Crystal) provides hover type info
# (`def greet(name : String) : String`) and go-to-definition.
def greet(name : String) : String
  "Hello, #{name}!"
end

puts greet("Ada")
