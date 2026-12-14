# pragma version ^0.4.0

@external
@pure
def prime_bounds() -> (uint256, uint256, uint256):
    primes: uint256[5] = [2, 3, 5, 7, 11]
    return len(primes), primes[0], primes[4]
