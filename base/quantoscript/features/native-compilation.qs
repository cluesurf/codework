# Compile via QuantoScript's C99 native backend:
# qs build hello.qs -o hello
# ./hello

func greet(name) {
    return "Hello, " + name + "!"
}

print(greet("Ada"))
