greeter := interface:
    Greet(Name : string) : string

friendly_greeter := class(greeter):
    Greet<override>(Name : string) : string =
        "Hello, {Name}!"

Welcome(Target : greeter) : string =
    Target.Greet("Ada")

RunInterface() : string =
    Welcome(friendly_greeter{})
