from stats import min, max

proc summarizeBounds(a, b: int): (int, int) =
  # Only min and max are imported from stats; stats.abs stays out of scope.
  (min(a, b), max(a, b))

echo summarizeBounds(3, 7)
