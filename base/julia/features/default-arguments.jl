function greet(name::String, punctuation::String = "!")::String
    return "Hello, $(name)$(punctuation)"
end

println(greet("Ada"))
println(greet("Ada", "?"))
