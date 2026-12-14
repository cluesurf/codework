from "stats.qs" import min, max

# Only min and max enter scope; calling abs(-3) raises an unbound-name error.
print(min(3, 7))
print(max(3, 7))
