from stats import min, max


def summarize_bounds(a: int, b: int) -> tuple[int, int]:
    # Only min and max are imported from stats; stats.abs is not imported.
    return (min(a, b), max(a, b))
