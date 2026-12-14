is_ready = True
has_error = False

can_proceed = is_ready and not has_error
blocked = not is_ready or has_error
comparison_or = False or (3 > 5)

# Integers are truthy in boolean contexts, while bool remains a distinct type.
assert can_proceed is True
assert blocked is False
assert comparison_or is False
assert type(True) is bool and type(1) is not bool
assert bool(1) is True
print(can_proceed, blocked, comparison_or, type(True) is bool)
