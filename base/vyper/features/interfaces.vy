# pragma version ^0.4.0

interface Greeter:
    def greet(name: String[32]) -> String[64]: pure

@external
@pure
def greet(name: String[32]) -> String[64]:
    return concat("Hello, ", name, "!")

@external
@view
def call_greeter(target: Greeter) -> String[64]:
    return staticcall target.greet("Ada")
