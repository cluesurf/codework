# Run with CPython's copy-and-patch JIT (Python 3.13+): PYTHON_JIT=1 python3 jit_sum.py
# Or under PyPy's tracing JIT: pypy3 jit_sum.py
import sys


def sum_step(limit: int) -> int:
    total = 0
    for value in range(1, limit + 1):
        total += value
    return total


def jit_tier_report() -> str:
    jit = getattr(sys, "_jit", None)
    if jit is not None and jit.is_enabled():
        return "native jit active" if jit.is_active() else "jit enabled (warming up)"
    return "interpreter (enable PYTHON_JIT=1 or PyPy)"


result = sum_step(100_000)
print(result)
print(jit_tier_report())
