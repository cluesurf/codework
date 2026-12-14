// Default parameter values apply when the trailing argument is omitted
def greet(name: string, punctuation = "!") -> string:
    return "Hello, " + name + punctuation

print(greet("Ada"))
print(greet("Ada", "?"))
