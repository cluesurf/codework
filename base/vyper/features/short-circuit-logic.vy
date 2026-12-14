# pragma version ^0.4.0

probe_count: public(uint256)

@internal
def _probe_side_effect() -> bool:
    self.probe_count += 1
    return True

@internal
@pure
def _safe_divides(divisor: uint256, dividend: uint256) -> bool:
    return divisor != 0 and (dividend % divisor == 0)

@external
def run_short_circuit() -> (bool, bool, uint256):
    divides: bool = self._safe_divides(0, 10)
    skipped: bool = True or self._probe_side_effect()
    return divides, skipped, self.probe_count
