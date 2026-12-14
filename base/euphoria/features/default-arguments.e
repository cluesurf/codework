function greet(sequence name, sequence punctuation = "!")
    return "Hello, " & name & punctuation
end function

puts(1, greet("Ada") & "\n")
puts(1, greet("Ada", "?") & "\n")
