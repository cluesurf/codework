# Transpile QuantoScript into readable C99 source and compile with cc:
# qs c greet.qs -o greet.c && cc -O2 greet.c -o greet && ./greet

func greet(name) {
    return "Hello, " + name + "!"
}

print(greet("Ada"))
