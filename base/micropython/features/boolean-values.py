is_ready = True
has_error = False

allowed = is_ready and not has_error
blocked = (not is_ready) or has_error
check_false = False or (3 > 5)

assert allowed is True and blocked is False and check_false is False
assert type(True) is bool
print(allowed, blocked, check_false, type(True) is bool)
