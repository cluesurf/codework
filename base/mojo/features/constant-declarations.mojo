comptime MAX_RETRIES = 3


fn total_attempts(extra: Int) -> Int:
    return MAX_RETRIES + extra


fn main():
    print(total_attempts(2))
