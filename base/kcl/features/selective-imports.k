# KCL imports modules explicitly without wildcard namespace pollution.
import .stats

minValue = stats.min
maxValue = stats.max

assert minValue(3, 7) == 3
assert maxValue(3, 7) == 7
# abs(-3) via stats is not exposed unless explicitly referenced as stats.abs
