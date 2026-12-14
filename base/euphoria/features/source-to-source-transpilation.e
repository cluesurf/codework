-- Transpile to readable C source and compile:
-- euc -keep greet.e
function greet(sequence name)
    return "Hello, " & name & "!"
end function

puts(1, greet("Ada") & "\n")
