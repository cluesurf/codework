is_ready = True
has_error = False

ready_ok = is_ready and not has_error
blocked = not is_ready or has_error
comparison = False or (3 > 5)
is_bool_type = type(True) is bool
int_is_not_bool = type(1) is bool

assert ready_ok is True
assert blocked is False
assert comparison is False
assert is_bool_type is True
assert int_is_not_bool is False
print(ready_ok, blocked, comparison, is_bool_type)
