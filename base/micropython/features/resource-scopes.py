class MockLock:
    def __init__(self, log):
        self.log = log

    def __enter__(self):
        self.log.append("acquired")
        return self

    def __exit__(self, exc_type, exc_value, traceback):
        self.log.append("released")
        return False


ok_log = []
with MockLock(ok_log):
    ok_log.append("work")
print(ok_log)

fail_log = []
try:
    with MockLock(fail_log):
        raise RuntimeError("abort")
except RuntimeError:
    print(fail_log)
