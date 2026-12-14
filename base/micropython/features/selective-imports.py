from stats import min, max


def summarize_bounds(a, b):
    # Only min and max are imported from stats; stats.abs is unbound here.
    return (min(a, b), max(a, b))
