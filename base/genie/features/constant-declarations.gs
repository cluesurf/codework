[indent=4]

const MAX_RETRIES : int = 3

def total_attempts (extra : int) : int
    return MAX_RETRIES + extra

init
    print ("%d", total_attempts (2))
