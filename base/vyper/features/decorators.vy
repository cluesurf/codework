# pragma version ^0.4.0

history: public(DynArray[uint256, 32])

@internal
def _record(x: uint256):
    self.history.append(x)

@external
@nonreentrant
def triple(x: uint256) -> uint256:
    self._record(x)
    return x * 3
