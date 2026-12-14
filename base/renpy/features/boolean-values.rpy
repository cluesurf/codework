default is_ready = True
default has_error = False

label start:
    $ can_run = is_ready and not has_error
    $ blocked = (not is_ready) or has_error
    $ int_is_bool = type(1) is bool
    "can_run=[can_run], blocked=[blocked], int_is_bool=[int_is_bool]"
    return
