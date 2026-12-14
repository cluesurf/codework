[indent=4]

def greet (name : string, punctuation : string = "!") : string
    return "Hello, %s%s".printf (name, punctuation)

init
    print ("%s", greet ("Ada"))
    print ("%s", greet ("Ada", "?"))
