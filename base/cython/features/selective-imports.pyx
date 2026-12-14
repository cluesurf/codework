# cython: language_level=3
from stats import min, max


cpdef tuple summarize_bounds(int first, int second):
    # Only min and max are imported from stats; stats.abs is not in scope.
    return (min(first, second), max(first, second))
