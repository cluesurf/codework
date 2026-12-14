local C = terralib.includec("string.h")

terra checkGreeting() : bool
    var greeting : rawstring = "Hello, \"world\"\n"
    var len = C.strlen(greeting)
    return len == 15 and greeting[len - 1] == 10
end

print(checkGreeting())
