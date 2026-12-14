# pragma version ^0.4.0

@external
@pure
def inspect_magic() -> (uint256, Bytes[1], Bytes[1]):
    magic: Bytes[4] = b"PNG\x0a"
    first_octet: Bytes[1] = slice(magic, 0, 1)
    last_octet: Bytes[1] = slice(magic, 3, 1)
    return len(magic), first_octet, last_octet
