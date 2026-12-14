import math
import random


def sample_bernoulli(
    trace: dict[str, tuple[bool, float]],
    site: str,
    probability: float,
    generator: random.Random,
) -> bool:
    choice = generator.random() < probability
    log_probability = math.log(probability if choice else 1.0 - probability)
    trace[site] = (choice, log_probability)
    return choice


trace: dict[str, tuple[bool, float]] = {}
heads = sample_bernoulli(trace, "heads", 0.5, random.Random(42))
assert trace["heads"][0] is heads
assert math.isclose(trace["heads"][1], math.log(0.5))
print(heads, trace["heads"])
