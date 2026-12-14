import re

atomic_pattern = re.compile(r"a(?>bc|b)c")
backtracking_pattern = re.compile(r"a(bc|b)c")

print(bool(atomic_pattern.fullmatch("abc")))
print(bool(backtracking_pattern.fullmatch("abc")))
print(bool(atomic_pattern.fullmatch("abcc")))
