fn greet(name: String, punctuation: String = "!") -> String:
    return "Hello, " + name + punctuation


fn main():
    print(greet("Ada"))
    print(greet("Ada", "?"))
