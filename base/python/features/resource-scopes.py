class MockLock:
    def __init__(self, log: list[str]) -> None:
        self.log = log

    def __enter__(self) -> "MockLock":
        self.log.append("acquired")
        return self

    def __exit__(self, exc_type, exc_val, exc_tb) -> None:
        self.log.append("released")


normal_log: list[str] = []
with MockLock(normal_log):
    normal_log.append("work")

failed_log: list[str] = []
try:
    with MockLock(failed_log):
        raise RuntimeError("abort")
except RuntimeError as error:
    print(normal_log, failed_log, error)
