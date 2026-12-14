def greet(name as string, punctuation as string = "!") as string:
    return "Hello, $(name)$(punctuation)"

print(greet("Ada"))       # Hello, Ada!
print(greet("Ada", "?"))  # Hello, Ada?
