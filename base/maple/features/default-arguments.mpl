# Optional positional parameters supply defaults when omitted by the caller.
Greet := proc(name::string, punctuation::string := "!")
    return cat("Hello, ", name, punctuation);
end proc:

print(Greet("Ada"));      # "Hello, Ada!"
print(Greet("Ada", "?")); # "Hello, Ada?"
