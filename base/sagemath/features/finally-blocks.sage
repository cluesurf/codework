def run_with_cleanup(should_fail, log):
    log.append("open")
    try:
        if should_fail:
            raise RuntimeError("operation failed")
    finally:
        log.append("closed")


normal_log = []
run_with_cleanup(False, normal_log)
assert normal_log == ["open", "closed"]

failed_log = []
try:
    run_with_cleanup(True, failed_log)
except RuntimeError:
    pass

assert failed_log == ["open", "closed"]
print(normal_log, failed_log)
