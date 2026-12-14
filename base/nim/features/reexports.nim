# math_internal.nim exports `proc clamp*(x, lo, hi: int): int`
# prelude.nim reexports `clamp` so callers import only `prelude`:
from math_internal import clamp
export clamp

# Downstream callers write `import prelude` and call `prelude.clamp(15, 0, 10)`.
echo clamp(15, 0, 10)
echo clamp(-2, 0, 10)
