from stats import min, max


def summarize_bounds(first: int, second: int) -> tuple[int, int]:
    # Only min and max are imported from stats; stats.abs is not bound here.
    return (min(first, second), max(first, second))
