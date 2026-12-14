log: list[str] = []


class TrackedBuffer:
    def __init__(self, label: str) -> None:
        self.label = label

    def __del__(self) -> None:
        log.append(f"deinit:{self.label}")


first: TrackedBuffer | None = TrackedBuffer("alpha")
second: TrackedBuffer | None = first

first = None
assert log == []
print("after clearing first:", log)

second = None
assert log == ["deinit:alpha"]
print("after clearing second:", log)
