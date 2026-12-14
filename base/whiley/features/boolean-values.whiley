function checkFlags(bool isReady, bool hasError) -> (bool ok, bool failed):
    bool ok = isReady && !hasError
    bool failed = !isReady || hasError
    return ok, failed

public export method test():
    bool a, bool b = checkFlags(true, false)
    assume a == true && b == false
