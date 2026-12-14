import math


def score_trace(choice: bool) -> float:
    log_prior = math.log(0.5)
    log_factor = math.log(3.0) if choice else math.log(1.0)
    return log_prior + log_factor


weights = {choice: math.exp(score_trace(choice)) for choice in (True, False)}
total_weight = weights[True] + weights[False]
posterior_true = weights[True] / total_weight
posterior_false = weights[False] / total_weight

assert math.isclose(posterior_true, 0.75)
assert math.isclose(posterior_false, 0.25)
print(f"P(x=True)={posterior_true:.2f} P(x=False)={posterior_false:.2f}")
