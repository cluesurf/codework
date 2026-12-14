# Import only the selected symbols from module Stats; Stats.abs remains unbound.
import Stats.min
import Stats.max

def summarizeBounds(first as int, second as int) as (int):
    return (min(first, second), max(first, second))

lower, upper = summarizeBounds(3, 7)
print("min=$(lower), max=$(upper)")  # min=3, max=7
# abs(-3)  # compile error: unknown identifier 'abs' (not imported)
