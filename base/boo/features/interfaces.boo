interface Greeter:
    def greet(name as string) as string

class FriendlyGreeter(Greeter):
    def greet(name as string) as string:
        return "Hello, $(name)!"

greeter as Greeter = FriendlyGreeter()
print(greeter.greet("Ada"))  # Hello, Ada!
