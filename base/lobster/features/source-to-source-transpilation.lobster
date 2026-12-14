// Transpile to standalone C++ with `lobster --cpp greet.lobster`
def greet(name: string) -> string:
    return "Hello, " + name + "!"

print(greet("Ada"))
