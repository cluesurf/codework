proc greet {name {punctuation "!"}} {
    return "Hello, $name$punctuation"
}

puts [greet "Ada"]
puts [greet "Ada" "?"]
