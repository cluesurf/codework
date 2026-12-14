def run_with_cleanup(should_fail: bool, log: list[str]) -> None:
    log.append("open")
    try:
        if should_fail:
            raise RuntimeError("boom")
    finally:
        log.append("closed")


ok_log: list[str] = []
run_with_cleanup(False, ok_log)
err_log: list[str] = []
caught = ""
try:
    run_with_cleanup(True, err_log)
except RuntimeError as error:
    caught = str(error)
print(ok_log, err_log, caught)
