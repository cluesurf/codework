from stats import min, max


fn main():
    print(min(3, 7))
    print(max(3, 7))
    # Referencing `stats.abs` directly is rejected because only `min` and `max` were imported.
