# Bring only `min` and `max` from `stats` into scope; `stats.abs` stays unimported.
from stats import min, max


def summarize_bounds(first, second):
    return (min(first, second), max(first, second))


assert summarize_bounds(3, 7) == (3, 7)
