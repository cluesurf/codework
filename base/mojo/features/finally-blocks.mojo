from std.collections import List


fn run_with_cleanup(should_fail: Bool, mut log: List[String]) raises:
    try:
        log.append("open")
        if should_fail:
            raise Error("operation failed")
    finally:
        log.append("closed")


fn main():
    var ok_log = List[String]()
    try:
        run_with_cleanup(False, ok_log)
    except error:
        _ = error
    print(ok_log[0], ok_log[1])

    var fail_log = List[String]()
    try:
        run_with_cleanup(True, fail_log)
    except error:
        _ = error
    print(fail_log[0], fail_log[1])
