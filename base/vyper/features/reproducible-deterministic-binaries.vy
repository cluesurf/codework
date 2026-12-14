# pragma version ^0.4.0
# Deterministic EVM bytecode: vyper --no-bytecode-metadata -f bytecode hello.vy

@external
@pure
def hello() -> String[16]:
    return "Hello, Ada!"
