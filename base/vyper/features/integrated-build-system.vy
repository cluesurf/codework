# pragma version ^0.4.0
# Build with the native toolchain: vyper -f bytecode,abi greet_cli.vy

@external
@pure
def greet() -> String[16]:
    return "Hello, Ada!"
