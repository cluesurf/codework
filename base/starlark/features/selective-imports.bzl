load("//stats:stats.bzl", "max", "min")

def bounds_demo():
    # Only min and max are bound from stats.bzl; other unimported exports stay unbound.
    return (min(3, 7), max(3, 7))
