# pragma version ^0.4.0

pings: public(uint256)

@external
def record_ping():
    self.pings += 1
