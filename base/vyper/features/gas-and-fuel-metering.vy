# pragma version ^0.4.0

@external
@view
def spin(steps: uint256) -> (uint256, uint256):
    start_gas: uint256 = msg.gas
    acc: uint256 = 0
    for i: uint256 in range(steps, bound=100):
        acc += i
    return acc, start_gas - msg.gas
