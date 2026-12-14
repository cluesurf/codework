# Single .rpy source tree builds for desktop, Android, iOS, and Web.
define config.name = "Greeter"

init python:
    def greet(name):
        return "Hello, " + name + "!"

label start:
    $ line = greet("Ada")
    "[line]"
    return
