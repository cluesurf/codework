# cython: language_level=3

def run_with_cleanup(bint should_fail, list log):
    try:
        log.append("open")
        if should_fail:
            raise RuntimeError("operation failed")
    finally:
        log.append("closed")


ok_log = []
run_with_cleanup(False, ok_log)
print(ok_log)

fail_log = []
try:
    run_with_cleanup(True, fail_log)
except RuntimeError:
    print(fail_log)
