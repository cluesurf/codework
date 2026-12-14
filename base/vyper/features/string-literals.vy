# pragma version ^0.4.0

@external
@pure
def check_greeting() -> uint256:
    greeting: String[32] = "Hello, \"world\"\n"
    return len(greeting)
