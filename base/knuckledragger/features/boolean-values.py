is_ready = True
has_error = False

can_run = is_ready and not has_error
failed = (not is_ready) or has_error

assert can_run is True
assert failed is False
assert isinstance(is_ready, bool)
