[indent=4]

init
    is_ready : bool = true
    has_error : bool = false
    ok : bool = is_ready and not has_error
    failed : bool = not is_ready or has_error
    // Integers such as 1 are rejected where a bool is required.
    print ("ok=%s failed=%s", ok.to_string (), failed.to_string ())
