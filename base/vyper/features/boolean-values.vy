# pragma version ^0.4.0

@external
@pure
def check_flags() -> (bool, bool):
    is_ready: bool = True
    has_error: bool = False
    can_run: bool = is_ready and not has_error
    blocked: bool = (not is_ready) or has_error
    return can_run, blocked
