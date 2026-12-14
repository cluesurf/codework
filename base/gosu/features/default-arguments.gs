function greet(name : String, punctuation : String = "!") : String {
  return "Hello, ${name}${punctuation}"
}

print(greet("Ada"))
print(greet("Ada", "?"))
