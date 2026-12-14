[indent=4]

// Compile to readable C source with: valac -C greet.gs
def greet (name : string) : string
    return "Hello, %s!".printf (name)

init
    print ("%s", greet ("Ada"))
