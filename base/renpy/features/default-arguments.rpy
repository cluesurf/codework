init python:
    def greet(name, punctuation="!"):
        return "Hello, " + name + punctuation

label start:
    $ first = greet("Ada")
    $ second = greet("Ada", "?")
    "[first] / [second]"
    return
