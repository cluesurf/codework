# pragma version ^0.4.0
# Compiles directly to portable EVM bytecode via: vyper -f bytecode hello.vy

@external
@pure
def hello() -> String[16]:
    return "Hello, Ada!"
