# pragma version ^0.4.0

struct Metrics:
    count: int256
    ratio: decimal
    active: bool
    label: String[32]

@external
@pure
def default_metrics() -> Metrics:
    m: Metrics = empty(Metrics)
    return m
