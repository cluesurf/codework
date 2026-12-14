# pragma version ^0.4.0

call_counter: public(uint256)
counts: public(uint256[3])

@internal
def get_index() -> uint256:
    self.call_counter += 1
    return 1

@external
def bump_slot() -> (uint256, uint256):
    self.counts[self.get_index()] += 5
    return self.counts[1], self.call_counter
