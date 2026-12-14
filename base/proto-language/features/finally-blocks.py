def run_with_cleanup(should_fail: bool, log: list[str]) -> None:
    log.append("open")
    try:
        if should_fail:
            raise RuntimeError("operation failed")
    finally:
        log.append("closed")


normal_log: list[str] = []
run_with_cleanup(False, normal_log)
assert normal_log == ["open", "closed"]

error_log: list[str] = []
try:
    run_with_cleanup(True, error_log)
except RuntimeError:
    pass
assert error_log == ["open", "closed"]
print(normal_log, error_log)
