fn require_flag(flag: Bool) -> Bool:
    return flag


fn main():
    var is_ready: Bool = True
    var has_error: Bool = False
    print(is_ready and not has_error)
    print(not is_ready or has_error)
    print(False or (3 > 5))
    print(require_flag(is_ready))
    # require_flag(1) fails at compile time because Int is distinct from Bool.
