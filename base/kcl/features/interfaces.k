protocol GreeterProtocol:
    prefix: str

mixin FriendlyGreeterMixin for GreeterProtocol:
    greet = lambda name: str -> str {
        "${prefix}, ${name}!"
    }

schema FriendlyGreeter:
    mixin [FriendlyGreeterMixin]
    prefix: str = "Hello"

greeter = FriendlyGreeter {}
assert greeter.greet("Ada") == "Hello, Ada!"
