# pragma version ^0.4.0

@external
@pure
def pioneer_pair() -> (String[16], uint256):
    entry: (String[16], uint256) = ("Ada", 1843)
    name: String[16] = entry[0]
    year: uint256 = entry[1]
    return name, year
